/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2022 AllBinary 
 *  
 * By agreeing to this license you and any business entity you represent are 
 * legally bound to the AllBinary Open License Version 1 legal agreement. 
 *  
 * You may obtain the AllBinary Open License Version 1 legal agreement from 
 * AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
 *  
 * Created By: Travis Berthelot 
 *   
 */
// Generated Code Do Not Modify
module javax_microedition_lcdui_PostLoadPlatformImage;

import jall;
static import javax_microedition_lcdui_PlatformImage;

//PlatformNullImageJavaLibrary
class PostLoadPlatformImage : javax_microedition_lcdui_PlatformImage.PlatformImage
{
    alias PlatformImage = javax_microedition_lcdui_PlatformImage.PlatformImage;
    private static __gshared PostLoadPlatformImage jcell_instance;
    private static ref PostLoadPlatformImage instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new PostLoadPlatformImage();
}
    

    static PostLoadPlatformImage getInstance()
    {
        return PostLoadPlatformImage.instance;
    }
}

