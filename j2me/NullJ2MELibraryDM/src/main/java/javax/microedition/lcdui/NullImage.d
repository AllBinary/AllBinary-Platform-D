/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2025 AllBinary 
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
module javax_microedition_lcdui_NullImage;

import jall;
static import javax_microedition_lcdui_Image;

class NullImage : JObjectBase
{
    alias Image = javax_microedition_lcdui_Image.Image;
    private static __gshared Image[] jcell_NULL_IMAGE_ARRAY;
    static ref Image[] NULL_IMAGE_ARRAY() { jclinit(); return jcell_NULL_IMAGE_ARRAY; }
    private static __gshared Image jcell_NULL_IMAGE;
    static ref Image NULL_IMAGE() { jclinit(); return jcell_NULL_IMAGE; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_NULL_IMAGE_ARRAY = new Image[](0);
    jcell_NULL_IMAGE = new Image();
}
}

