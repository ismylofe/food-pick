$ErrorActionPreference = 'Stop'
$root = $PSScriptRoot; Set-Location $root
$sdk = "$env:LOCALAPPDATA\Android\Sdk"; $bt = "$sdk\build-tools\36.0.0"; $jar = "$sdk\platforms\android-37.0\android.jar"
$env:JAVA_HOME = 'C:\Program Files\Android\Android Studio\jbr'; $jb = "$env:JAVA_HOME\bin"
$ks = "$root\debug.keystore"
if (-not (Test-Path $ks)) { & "$jb\keytool.exe" -genkeypair -keystore $ks -storepass android -keypass android -alias key -keyalg RSA -keysize 2048 -validity 10000 -dname "CN=FoodPick" }
Remove-Item "$root\build" -Recurse -Force -ErrorAction SilentlyContinue
New-Item -ItemType Directory "$root\build\classes", "$root\build\dex" | Out-Null
& "$bt\aapt2.exe" compile --dir res -o build\res.zip
& "$bt\aapt2.exe" link -o build\base.apk -I $jar --manifest AndroidManifest.xml --min-sdk-version 24 --target-sdk-version 34 --version-code 1 --version-name 1.0 -A assets build\res.zip
& "$jb\javac.exe" --release 11 -cp $jar -d build\classes src\app\foodpick\MainActivity.java
& "$bt\d8.bat" --lib $jar --release --min-api 24 --output build\dex (Get-ChildItem build\classes -Recurse -Filter *.class | % FullName)
python -I -c "import zipfile;z=zipfile.ZipFile(r'build/base.apk','a');z.write(r'build/dex/classes.dex','classes.dex');z.close()"
& "$bt\zipalign.exe" -f -p 4 build\base.apk build\aligned.apk
& "$bt\apksigner.bat" sign --ks $ks --ks-pass pass:android --key-pass pass:android --out FoodPick.apk build\aligned.apk
& "$bt\apksigner.bat" verify FoodPick.apk
"OK: " + (Get-Item FoodPick.apk).Length + " bytes"
