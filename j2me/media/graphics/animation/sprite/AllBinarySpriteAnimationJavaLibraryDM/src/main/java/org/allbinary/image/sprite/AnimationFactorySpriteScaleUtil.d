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
module org_allbinary_image_sprite_AnimationFactorySpriteScaleUtil;

import jall;
static import javax_microedition_lcdui_Image;
static import javax_microedition_lcdui_game_Sprite;
static import org_allbinary_game_layer_SpriteFactory;
static import org_allbinary_graphics_opengles_OpenGLUtil;
static import org_allbinary_image_ImageCache;
static import org_allbinary_image_ImageCacheFactory;
static import org_allbinary_image_opengles_OpenGLESImageExclusionUtil;
static import org_allbinary_logic_math_J2SEMath;
static import org_allbinary_media_image_ImageScaleUtil;

class AnimationFactorySpriteScaleUtil : JObjectBase
{
    alias Image = javax_microedition_lcdui_Image.Image;
    alias Sprite = javax_microedition_lcdui_game_Sprite.Sprite;
    alias SpriteFactory = org_allbinary_game_layer_SpriteFactory.SpriteFactory;
    alias OpenGLUtil = org_allbinary_graphics_opengles_OpenGLUtil.OpenGLUtil;
    alias ImageCache = org_allbinary_image_ImageCache.ImageCache;
    alias ImageCacheFactory = org_allbinary_image_ImageCacheFactory.ImageCacheFactory;
    alias OpenGLESImageExclusionUtil = org_allbinary_image_opengles_OpenGLESImageExclusionUtil.OpenGLESImageExclusionUtil;
    alias J2SEMath = org_allbinary_logic_math_J2SEMath.J2SEMath;
    alias ImageScaleUtil = org_allbinary_media_image_ImageScaleUtil.ImageScaleUtil;
    private ImageCache imageCache;
    private ImageScaleUtil imageScaleUtil;
    private OpenGLUtil openGLUtil;
    private J2SEMath j2seMath;
    private OpenGLESImageExclusionUtil openGLESImageExclusionUtil;
    private static __gshared AnimationFactorySpriteScaleUtil jcell_instance;
    private static ref AnimationFactorySpriteScaleUtil instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new AnimationFactorySpriteScaleUtil();
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_AnimationFactorySpriteScaleUtil()
{
    this.imageCache = ImageCacheFactory.getInstance();
    this.imageScaleUtil = ImageScaleUtil.getInstance();
    this.openGLUtil = OpenGLUtil.getInstance();
    this.j2seMath = J2SEMath.getInstance();
    this.openGLESImageExclusionUtil = OpenGLESImageExclusionUtil.getInstance();
}

this()
{
    this.jfields_AnimationFactorySpriteScaleUtil();
}
    

    static AnimationFactorySpriteScaleUtil getInstance()
    {
        return AnimationFactorySpriteScaleUtil.instance;
    }
    

    Sprite createImage(Image image, int width, int height, int scaleWidth, int scaleHeight)
    {
        SpriteFactory spriteFactory = SpriteFactory.getInstance();
        Sprite sprite;
        Image scaledImage;
        if (scaleWidth != 0 && scaleHeight != 0) {
            float scaleX = (cast(float) (scaleWidth)) / (cast(float) (width));
            float scaleY = (cast(float) (scaleHeight)) / (cast(float) (height));
            if ((scaleX == 1.0f && scaleY == 1.0f) || (scaleX == 0.0f || scaleY == 0.0f)) {
                scaledImage = this.openGLUtil.addImage(image);
                sprite = spriteFactory.createSprite(scaledImage, width, height);
            } else {
                if (this.openGLESImageExclusionUtil.isCustomScaling(image)) {
                    int width2 = this.j2seMath.round(cast(float) ((scaleWidth)) - 0.5f);
                    int height2 = this.j2seMath.round(cast(float) ((scaleHeight)) - 0.5f);
                    int multiplesOf16Width = width2 / 16;
                    int by16Width = multiplesOf16Width * 16;
                    scaleX = (cast(float) (by16Width)) / cast(float) (width);
                    int multiplesOf16Height = height2 / 16;
                    int by16Height = multiplesOf16Height * 16;
                    scaleY = (cast(float) (by16Height)) / cast(float) (height);
                    if (scaleWidth < width) {
                        scaleX = scaleX * 2.35f;
                    }
                    if (scaleHeight < height) {
                        scaleY = scaleY * 2.35f;
                    }
                }
                scaledImage = this.imageScaleUtil.createImage2(this.imageCache, image, scaleX, 1.0f, scaleY, 1.0f, true);
                sprite = spriteFactory.createSprite(scaledImage, jdoubleToInt((cast(float) (width) * scaleX)), jdoubleToInt((cast(float) (height) * scaleY)));
            }
        } else {
            scaledImage = this.openGLUtil.addImage(image);
            sprite = spriteFactory.createSprite(scaledImage, width, height);
        }
        return sprite;
    }
}

