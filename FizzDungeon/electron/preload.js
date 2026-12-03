const {contextBridge,ipcRenderer}=require('electron');
contextBridge.exposeInMainWorld('fizzExit',()=>ipcRenderer.send('quit'));
