/*
 *
 * AllBinary Open License Version 1
 * Copyright (c) 2011 AllBinary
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
module org_allbinary_image_PaintableToImageUtil;

import jall;
static import javax_microedition_lcdui_Graphics;
static import javax_microedition_lcdui_Image;
static import org_allbinary_graphics_paint_PaintableInterface;
static import org_allbinary_image_GameFeatureImageCacheFactory;

class PaintableToImageUtil : JObjectBase
{
    alias Graphics = javax_microedition_lcdui_Graphics.Graphics;
    alias Image = javax_microedition_lcdui_Image.Image;
    alias PaintableInterface = org_allbinary_graphics_paint_PaintableInterface.PaintableInterface;
    alias GameFeatureImageCacheFactory = org_allbinary_image_GameFeatureImageCacheFactory.GameFeatureImageCacheFactory;
    private static __gshared PaintableToImageUtil jcell_instance;
    private static ref PaintableToImageUtil instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new PaintableToImageUtil();
}
    

    static Image getImage(PaintableInterface paintableInterface, int width, int height)
    {
        Image image = jcast!(Image)(GameFeatureImageCacheFactory.getInstance().get(jclassName(PaintableToImageUtil.instance), width, height));
        Graphics graphics = image.getGraphics();
        paintableInterface.paint(graphics);
        return image;
    }
}

