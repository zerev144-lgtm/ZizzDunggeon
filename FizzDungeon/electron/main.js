const {app,BrowserWindow,ipcMain,Menu}=require('electron');
const path=require('path');
function mk(){
  const w=new BrowserWindow({width:1280,height:760,backgroundColor:'#0f0a18',autoHideMenuBar:true,
    webPreferences:{preload:path.join(__dirname,'preload.js'),contextIsolation:true,nodeIntegration:false}});
  Menu.setApplicationMenu(null);
  w.loadFile(path.join(__dirname,'..','www','index.html'));
}
app.whenReady().then(mk);
ipcMain.on('quit',()=>app.quit());
app.on('window-all-closed',()=>app.quit());
