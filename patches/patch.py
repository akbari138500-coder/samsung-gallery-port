#!/usr/bin/env python3
"""Apply Samsung Gallery port patches to an apktool-decoded tree.

1. Samsung uses-feature -> required=false (install blocker on non-Samsung).
2. Copy stub classes for Samsung framework classes the app references
   (SemFloatingFeature, cover/allshare/media listeners, ...). Without
   them, classes implementing Samsung listener interfaces (e.g. the
   video thumbnail loader) fail to load with NoClassDefFoundError.
3. Neutralise Samsung-only framework APIs on android.* classes:
   - Build.VERSION SEM_PLATFORM_INT/SEM_INT -> 160000 (One UI 7) and
     SEM_FIRST_SDK_INT -> 34. NOTE: 0 was tried first and crashed on
     device (2026-12-30 bugreport): SEM=0 selects MediaUriGed, whose
     getRawQueryUri() throws UnsupportedOperationException, while the
     database layer still issues SecMp raw queries at startup
     (ListDataPublisher.publishTimelineFakeData). With a Samsung SEM
     value the app uses MediaUriSecU -> content://secmedia, which we
     provide ourselves via SecMediaProvider (see provider/).
   - UserHandle SEM_* fields -> null.
   - sem* method calls on android.* -> safe defaults (void: nop;
     value: 0/null; builder-style: return receiver).
     semSetMarginsRelative -> AOSP setMarginsRelative (same semantics).
     These calls are unguarded in places like album-list binding and
     GalleryTextView, so they would crash with NoSuchMethodError.
   - sem* field accesses on android.* (iget/iput/sget/sput) -> 0/false/
     null on read, nop on write. Samsung adds fields like
     BitmapFactory$Options.semInCreateGainmap and
     Configuration.semDisplayDeviceType to framework classes; reads are
     unguarded (BitmapOptions.toString, Sem110.isMainScreen), so they
     would crash with NoSuchFieldError on AOSP. AOSP has no semXxx
     camelCase fields, so the general rule is safe.
"""
import os, re, shutil, sys

root = sys.argv[1]
manifest = os.path.join(root, 'AndroidManifest.xml')
s = open(manifest).read()
for feat in ('com.samsung.android.api.version.3001',
             'com.samsung.feature.samsung_experience_mobile'):
    s = s.replace(f'<uses-feature android:name="{feat}"/>',
                  f'<uses-feature android:name="{feat}" android:required="false"/>')
# Register our own content://secmedia provider (Samsung MediaProvider
# does not exist on non-Samsung devices; Gallery queries it at startup).
PROVIDER = ('<provider android:authorities="secmedia" android:exported="true" '
            'android:name="com.mahdi.galleryport.SecMediaProvider"/>')
if 'android:authorities="secmedia"' not in s:
    s = s.replace('</application>', PROVIDER + '</application>')
open(manifest, 'w').write(s)

smali_dirs = sorted(d for d in os.listdir(root) if d.startswith('smali'))
dest = os.path.join(root, smali_dirs[-1])
shutil.copytree(os.path.join(os.path.dirname(__file__), 'stubs'),
                dest, dirs_exist_ok=True)
provider_smali = os.path.join(os.path.dirname(__file__), 'provider-smali')
if os.path.isdir(provider_smali):
    shutil.copytree(provider_smali, dest, dirs_exist_ok=True)
    print('secmedia provider smali copied')
else:
    print('WARNING: provider-smali missing; secmedia provider not included')

SEM_FIELD = re.compile(
    r'(?P<indent>[ ]*)sget(?P<obj>-object)? (?P<reg>[vp]\d+), '
    r'Landroid/os/(?:Build\$VERSION|UserHandle);->(?P<field>SEM\w+):[\w/$;]+')

def sem_value(field):
    if field in ('SEM_PLATFORM_INT', 'SEM_INT'):
        return '0x27100'  # 160000 = One UI 7
    if field == 'SEM_FIRST_SDK_INT':
        return '0x22'     # 34
    return '0x0'
SEM_CALL = re.compile(
    r'(?P<indent>[ ]*)invoke-(?:static|virtual|direct|super|interface)'
    r'(?P<range>/range)? \{(?P<regs>[^}]*)\}, '
    r'Landroid/[\w/$]+;->(?P<name>sem\w+)\((?P<params>[^)]*)\)(?P<ret>[\w/\[\];$]+)\n'
    r'(?P<mid>(?:[ ]*\.line \d+\n|[ ]*\n)*)'
    r'(?P<move>[ ]*move-result(?P<wide>-wide|-object)? (?P<mreg>[vp]\d+)\n)?')
# builder-style calls whose result is chained: return the receiver
RETURN_RECEIVER = {'semSetPopOverOptions', 'semSetChooserPopOverPosition',
                   'semAddTag'}

def fix_sem_call(m):
    indent, name, ret = m.group('indent'), m.group('name'), m.group('ret')
    if name == 'semSetMarginsRelative':
        return m.group(0).replace('semSetMarginsRelative', 'setMarginsRelative')
    if ret == 'V':
        return f'{indent}nop\n'
    mreg = m.group('mreg')
    if not mreg:  # result ignored
        return f'{indent}nop\n'
    if name in RETURN_RECEIVER:
        receiver = m.group('regs').split(',')[0].strip().split(' ')[0]
        if '..' in receiver:
            receiver = receiver.split('..')[0].strip()
        return f'{indent}move-object {mreg}, {receiver}\n'
    if ret in 'JD':
        return f'{indent}const-wide/16 {mreg}, 0x0\n'
    return f'{indent}const/4 {mreg}, 0x0\n'

SEM_FIELD_ACCESS = re.compile(
    r'(?P<indent>[ ]*)(?P<op>[is](?:get|put)(?P<kind>-boolean|-byte|-char'
    r'|-short|-object|-wide)?) (?P<reg>[vp]\d+)(?:, [vp]\d+)?, '
    r'Landroid/[\w/$]+;->sem[A-Z]\w*:[\w/\[\];$]+')

def fix_sem_field(m):
    indent, op, reg = m.group('indent'), m.group('op'), m.group('reg')
    if 'put' in op:
        return f'{indent}nop'
    if m.group('kind') == '-wide':
        return f'{indent}const-wide/16 {reg}, 0x0'
    return f'{indent}const/4 {reg}, 0x0'

changed = 0
for d in smali_dirs:
    for dp, _, fs in os.walk(os.path.join(root, d)):
        for f in fs:
            if not f.endswith('.smali'):
                continue
            p = os.path.join(dp, f)
            t = open(p, errors='ignore').read()
            orig = t
            t = SEM_FIELD.sub(
                lambda m: (f"{m.group('indent')}const/4 {m.group('reg')}, 0x0"
                           if m.group('obj') else
                           f"{m.group('indent')}const {m.group('reg')}, "
                           f"{sem_value(m.group('field'))}"), t)
            t = SEM_CALL.sub(fix_sem_call, t)
            t = SEM_FIELD_ACCESS.sub(fix_sem_field, t)
            if t != orig:
                open(p, 'w').write(t)
                changed += 1
print(f'patched manifest + stubs into {dest}; sem-neutralised {changed} files')
