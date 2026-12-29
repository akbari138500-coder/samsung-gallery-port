#!/usr/bin/env python3
"""Apply Samsung Gallery port patches to an apktool-decoded tree.

1. Samsung uses-feature -> required=false (install blocker on non-Samsung).
2. Copy stub classes for Samsung framework classes the app references
   (SemFloatingFeature, cover/allshare/media listeners, ...). Without
   them, classes implementing Samsung listener interfaces (e.g. the
   video thumbnail loader) fail to load with NoClassDefFoundError.
3. Neutralise Samsung-only framework APIs on android.* classes:
   - Build.VERSION SEM_PLATFORM_INT/SEM_INT/SEM_FIRST_SDK_INT field reads
     -> 0 (app then selects its GedApiCompatImpl fallback, as designed).
   - UserHandle SEM_* fields -> null.
   - sem* method calls on android.* -> safe defaults (void: nop;
     value: 0/null; builder-style: return receiver).
     semSetMarginsRelative -> AOSP setMarginsRelative (same semantics).
   These calls are unguarded in places like album-list binding and
   GalleryTextView, so they would crash with NoSuchMethodError.
"""
import os, re, shutil, sys

root = sys.argv[1]
manifest = os.path.join(root, 'AndroidManifest.xml')
s = open(manifest).read()
for feat in ('com.samsung.android.api.version.3001',
             'com.samsung.feature.samsung_experience_mobile'):
    s = s.replace(f'<uses-feature android:name="{feat}"/>',
                  f'<uses-feature android:name="{feat}" android:required="false"/>')
open(manifest, 'w').write(s)

smali_dirs = sorted(d for d in os.listdir(root) if d.startswith('smali'))
dest = os.path.join(root, smali_dirs[-1])
shutil.copytree(os.path.join(os.path.dirname(__file__), 'stubs'),
                dest, dirs_exist_ok=True)

SEM_FIELD = re.compile(
    r'(?P<indent>[ ]*)sget(?P<obj>-object)? (?P<reg>[vp]\d+), '
    r'Landroid/os/(?:Build\$VERSION|UserHandle);->SEM\w+:[\w/$;]+')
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
                lambda m: f"{m.group('indent')}const/4 {m.group('reg')}, 0x0", t)
            t = SEM_CALL.sub(fix_sem_call, t)
            if t != orig:
                open(p, 'w').write(t)
                changed += 1
print(f'patched manifest + stubs into {dest}; sem-neutralised {changed} files')
