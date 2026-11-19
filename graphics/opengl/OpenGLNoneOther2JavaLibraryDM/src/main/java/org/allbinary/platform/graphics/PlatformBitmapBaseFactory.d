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
module org_allbinary_platform_graphics_PlatformBitmapBaseFactory;

import jall;
static import javax_microedition_lcdui_Image;
static import org_allbinary_platform_graphics_PlatformBitmapBase;

class PlatformBitmapBaseFactory : JObjectBase
{
    alias Image = javax_microedition_lcdui_Image.Image;
    alias PlatformBitmapBase = org_allbinary_platform_graphics_PlatformBitmapBase.PlatformBitmapBase;
    private static __gshared PlatformBitmapBaseFactory jcell_NULL_PLATFORM_BITMAP_BASE_FACTORY;
    static ref PlatformBitmapBaseFactory NULL_PLATFORM_BITMAP_BASE_FACTORY() { jclinit(); return jcell_NULL_PLATFORM_BITMAP_BASE_FACTORY; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_NULL_PLATFORM_BITMAP_BASE_FACTORY = new PlatformBitmapBaseFactory();
}
    

    PlatformBitmapBase createBitmap(Image image)
    {
        return PlatformBitmapBase.NULL_PLATFORM_BITMAP_BASE;
    }
}

