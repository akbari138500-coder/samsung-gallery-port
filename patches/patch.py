#!/usr/bin/env python3
"""Apply Samsung Gallery port patches to an apktool-decoded tree."""
import shutil, sys, os
root = sys.argv[1]
manifest = os.path.join(root, 'AndroidManifest.xml')
s = open(manifest).read()
for feat in ('com.samsung.android.api.version.3001',
             'com.samsung.feature.samsung_experience_mobile'):
    s = s.replace(f'<uses-feature android:name="{feat}"/>',
                  f'<uses-feature android:name="{feat}" android:required="false"/>')
open(manifest, 'w').write(s)
# copy Sem* framework stubs into last smali dir
smali_dirs = sorted(d for d in os.listdir(root) if d.startswith('smali'))
dest = os.path.join(root, smali_dirs[-1])
shutil.copytree(os.path.join(os.path.dirname(__file__), 'stubs'),
                dest, dirs_exist_ok=True)
print('patched manifest + stubs into', dest)
