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
module org_allbinary_platform_graphics_PlatformBitmapBase;

import jall;
static import javax_microedition_lcdui_Image;
static import javax_microedition_lcdui_NullImage;
static import org_allbinary_graphics_color_BasicColor;
static import org_allbinary_graphics_color_BasicColorFactory;

class PlatformBitmapBase : JObjectBase
{
    alias Image = javax_microedition_lcdui_Image.Image;
    alias NullImage = javax_microedition_lcdui_NullImage.NullImage;
    alias BasicColor = org_allbinary_graphics_color_BasicColor.BasicColor;
    alias BasicColorFactory = org_allbinary_graphics_color_BasicColorFactory.BasicColorFactory;
    int alpha = 255;
    BasicColor basicColor;
    private static __gshared PlatformBitmapBase jcell_NULL_PLATFORM_BITMAP_BASE;
    static ref PlatformBitmapBase NULL_PLATFORM_BITMAP_BASE() { jclinit(); return jcell_NULL_PLATFORM_BITMAP_BASE; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_NULL_PLATFORM_BITMAP_BASE = new PlatformBitmapBase();
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_PlatformBitmapBase()
{
    this.basicColor = BasicColorFactory.getInstance().NULL_COLOR;
}

this()
{
    this.jfields_PlatformBitmapBase();
}
    

    int getWidth()
    {
        return 0;
    }
    

    int getHeight()
    {
        return 0;
    }
    

    Image getImage()
    {
        return NullImage.NULL_IMAGE;
    }
}

