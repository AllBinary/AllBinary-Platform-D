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
module org_allbinary_image_AnimationFactoryImageScaleUtil;

import jall;
static import javax_microedition_lcdui_Image;
static import org_allbinary_animation_image_AnimationFactoryInitializationVisitor;
static import org_allbinary_animation_image_BaseImageAnimationFactory;
static import org_allbinary_media_ScaleProperties;
static import org_allbinary_media_image_ImageJ2MEScaleUtil;

class AnimationFactoryImageScaleUtil : JObjectBase
{
    alias Image = javax_microedition_lcdui_Image.Image;
    alias AnimationFactoryInitializationVisitor = org_allbinary_animation_image_AnimationFactoryInitializationVisitor.AnimationFactoryInitializationVisitor;
    alias BaseImageAnimationFactory = org_allbinary_animation_image_BaseImageAnimationFactory.BaseImageAnimationFactory;
    alias ScaleProperties = org_allbinary_media_ScaleProperties.ScaleProperties;
    alias ImageJ2MEScaleUtil = org_allbinary_media_image_ImageJ2MEScaleUtil.ImageJ2MEScaleUtil;
    private ImageJ2MEScaleUtil imageScaleUtil;
    private static __gshared AnimationFactoryImageScaleUtil jcell_instance;
    private static ref AnimationFactoryImageScaleUtil instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new AnimationFactoryImageScaleUtil();
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_AnimationFactoryImageScaleUtil()
{
    this.imageScaleUtil = ImageJ2MEScaleUtil.getInstance();
}

this()
{
    this.jfields_AnimationFactoryImageScaleUtil();
}
    

    static AnimationFactoryImageScaleUtil getInstance()
    {
        return AnimationFactoryImageScaleUtil.instance;
    }
    

    Image createImage(Image image, int width, int height, int scaleWidth, int scaleHeight)
    {
        Image scaledImage;
        if (scaleWidth != 0 && scaleHeight != 0) {
            float scaleX = (cast(float) (scaleWidth)) / (cast(float) (width));
            float scaleY = (cast(float) (scaleHeight)) / (cast(float) (height));
            if ((scaleX == 1.0f && scaleY == 1.0f) || (scaleX == 0.0f || scaleY == 0.0f)) {
                scaledImage = image;
            } else {
                int scaledWidth = jdoubleToInt((scaleX * cast(float) (width)));
                int scaledHeight = jdoubleToInt((scaleY * cast(float) (height)));
                scaledImage = this.imageScaleUtil.scale(image, scaledWidth, scaledHeight);
            }
        } else {
            scaledImage = image;
        }
        return scaledImage;
    }
    

    void processAdjust(BaseImageAnimationFactory baseImageAnimationFactory)
    {
        ScaleProperties scaleProperties = baseImageAnimationFactory.getScalePropertiesP();
        if (scaleProperties.scaleWidth != 0 && scaleProperties.scaleHeight != 0) {
            AnimationFactoryInitializationVisitor animationFactoryInitializationVisitor = baseImageAnimationFactory.getAnimationFactoryInitializationVisitorP();
            float scaleX = (cast(float) (scaleProperties.scaleWidth)) / (cast(float) (animationFactoryInitializationVisitor.width));
            float scaleY = (cast(float) (scaleProperties.scaleHeight)) / (cast(float) (animationFactoryInitializationVisitor.height));
            if ((scaleX == 1.0f && scaleY == 1.0f) || (scaleX == 0.0f || scaleY == 0.0f)) {
            } else {
                animationFactoryInitializationVisitor.dx = jdoubleToInt((cast(float) (animationFactoryInitializationVisitor.originalDx) * scaleX));
                animationFactoryInitializationVisitor.dy = jdoubleToInt((cast(float) (animationFactoryInitializationVisitor.originalDy) * scaleY));
            }
        } else {
        }
    }
}

