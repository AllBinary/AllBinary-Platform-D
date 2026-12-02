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
module org_allbinary_image_AnimationFrameToImageUtil;

import jall;
static import javax_microedition_lcdui_Graphics;
static import javax_microedition_lcdui_Image;
static import org_allbinary_animation_Animation;
static import org_allbinary_image_GameFeatureImageCacheFactory;

class AnimationFrameToImageUtil : JObjectBase
{
    alias Graphics = javax_microedition_lcdui_Graphics.Graphics;
    alias Image = javax_microedition_lcdui_Image.Image;
    alias Animation = org_allbinary_animation_Animation.Animation;
    alias GameFeatureImageCacheFactory = org_allbinary_image_GameFeatureImageCacheFactory.GameFeatureImageCacheFactory;
    private static __gshared AnimationFrameToImageUtil jcell_instance;
    private static ref AnimationFrameToImageUtil instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new AnimationFrameToImageUtil();
}
    

    static AnimationFrameToImageUtil getInstance()
    {
        return AnimationFrameToImageUtil.instance;
    }
    

    Image getInstanceTranslate(int width, int height, Animation animationInterface)
    {
        Image image = jcast!(Image)(GameFeatureImageCacheFactory.getInstance().get(jclassName(AnimationFrameToImageUtil.instance), ((width * 3) >> 1), ((height * 3) >> 1)));
        Graphics graphics = image.getGraphics();
        int tranlateX = (width >> 2);
        int tranlateY = (height >> 2);
        graphics.translate(tranlateX, tranlateY);
        animationInterface.paintXY(graphics, 0, 0);
        graphics.translate(-tranlateX, -tranlateY);
        return image;
    }
    

    Image getInstanceWH(int width, int height, Animation animationInterface)
    {
        Image image = jcast!(Image)(GameFeatureImageCacheFactory.getInstance().get(jclassName(AnimationFrameToImageUtil.instance), width, height));
        Graphics graphics = image.getGraphics();
        animationInterface.paintXY(graphics, 0, 0);
        return image;
    }
}

