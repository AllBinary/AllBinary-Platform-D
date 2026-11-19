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
module org_allbinary_media_image_ImageModifierUtil;

import jall;
static import javax_microedition_lcdui_Image;
static import org_allbinary_graphics_color_BasicColor;

class ImageModifierUtil : JObjectBase
{
    alias Image = javax_microedition_lcdui_Image.Image;
    alias BasicColor = org_allbinary_graphics_color_BasicColor.BasicColor;
    private static __gshared ImageModifierUtil jcell_instance;
    private static ref ImageModifierUtil instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new ImageModifierUtil();
}
    

    static ImageModifierUtil getInstanceOrCreate()
    {
        return ImageModifierUtil.instance;
    }
    

    void setColor(Image unusedOriginalImage, Image image, int imageIndex, BasicColor basicColor)
    {
    }
    

    void changeColor(Image unusedOriginalImage, Image image, int imageIndex, BasicColor basicColor)
    {
    }
    

    void setAlpha(Image originalImage, Image image, int imageIndex, int alphaInt)
    {
    }
    

    Image[] getImageArray(Image[] originalImageArray)
    {
        return originalImageArray;
    }
    

    void handleImage(Image[] imageArray, int index, Image image)
    {
    }
    

    void reset()
    {
    }
}

