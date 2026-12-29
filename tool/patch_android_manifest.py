from pathlib import Path
manifest = Path('android/app/src/main/AndroidManifest.xml')
if manifest.exists():
    text = manifest.read_text(encoding='utf-8')
    text = text.replace('android:label="vibra"', 'android:label="Vibra"')
    manifest.write_text(text, encoding='utf-8')
