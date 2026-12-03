const fs=require('fs');
const f='android/app/src/main/AndroidManifest.xml';
let s=fs.readFileSync(f,'utf8');
if(!s.includes('screenOrientation')){s=s.replace('<activity','<activity android:screenOrientation="sensorLandscape"');fs.writeFileSync(f,s)}
console.log('manifest ok');
