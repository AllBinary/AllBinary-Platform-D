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
module org_allbinary_animation_image_ImageArrayBaseRotationAnimation;

import jall;
static import javax_microedition_lcdui_Graphics;
static import javax_microedition_lcdui_Image;
static import javax_microedition_lcdui_NullImage;
static import org_allbinary_DisposalUtil;
static import org_allbinary_animation_AnimationBehavior;
static import org_allbinary_animation_RotationAnimation;
static import org_allbinary_graphics_Anchor;
static import org_allbinary_logic_math_PrimitiveIntUtil;
static import org_allbinary_math_AngleInfo;
static import org_allbinary_media_image_ImageModifierUtil;
static import org_allbinary_util_CircularIndexUtil;

class ImageArrayBaseRotationAnimation : org_allbinary_animation_RotationAnimation.RotationAnimation
{
    alias Graphics = javax_microedition_lcdui_Graphics.Graphics;
    alias Image = javax_microedition_lcdui_Image.Image;
    alias NullImage = javax_microedition_lcdui_NullImage.NullImage;
    alias DisposalUtil = org_allbinary_DisposalUtil.DisposalUtil;
    alias AnimationBehavior = org_allbinary_animation_AnimationBehavior.AnimationBehavior;
    alias RotationAnimation = org_allbinary_animation_RotationAnimation.RotationAnimation;
    alias Anchor = org_allbinary_graphics_Anchor.Anchor;
    alias PrimitiveIntUtil = org_allbinary_logic_math_PrimitiveIntUtil.PrimitiveIntUtil;
    alias AngleInfo = org_allbinary_math_AngleInfo.AngleInfo;
    alias ImageModifierUtil = org_allbinary_media_image_ImageModifierUtil.ImageModifierUtil;
    alias CircularIndexUtil = org_allbinary_util_CircularIndexUtil.CircularIndexUtil;
    private ImageModifierUtil imageModifierUtil;
    private Image[] originalImageArray;
    private Image[] imageArray;
    private Image currentImage;
    private int totalFrames;
    private int anchor;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_ImageArrayBaseRotationAnimation()
{
    this.imageModifierUtil = ImageModifierUtil.getInstanceOrCreate();
    this.imageArray = NullImage.NULL_IMAGE_ARRAY;
    this.anchor = Anchor.TOP_LEFT;
}
    static if (__traits(hasMember, org_allbinary_animation_RotationAnimation.RotationAnimation, "getAnimationSize") && __traits(getOverloads, org_allbinary_animation_RotationAnimation.RotationAnimation, "getAnimationSize").length > 0) alias getAnimationSize = org_allbinary_animation_RotationAnimation.RotationAnimation.getAnimationSize;
    static if (__traits(hasMember, org_allbinary_animation_RotationAnimation.RotationAnimation, "setAlpha") && __traits(getOverloads, org_allbinary_animation_RotationAnimation.RotationAnimation, "setAlpha").length > 0) alias setAlpha = org_allbinary_animation_RotationAnimation.RotationAnimation.setAlpha;
    static if (__traits(hasMember, org_allbinary_animation_RotationAnimation.RotationAnimation, "nextRotation") && __traits(getOverloads, org_allbinary_animation_RotationAnimation.RotationAnimation, "nextRotation").length > 0) alias nextRotation = org_allbinary_animation_RotationAnimation.RotationAnimation.nextRotation;
    static if (__traits(hasMember, org_allbinary_animation_RotationAnimation.RotationAnimation, "previousRotation") && __traits(getOverloads, org_allbinary_animation_RotationAnimation.RotationAnimation, "previousRotation").length > 0) alias previousRotation = org_allbinary_animation_RotationAnimation.RotationAnimation.previousRotation;
    static if (__traits(hasMember, org_allbinary_animation_RotationAnimation.RotationAnimation, "setFrame") && __traits(getOverloads, org_allbinary_animation_RotationAnimation.RotationAnimation, "setFrame").length > 0) alias setFrame = org_allbinary_animation_RotationAnimation.RotationAnimation.setFrame;
    static if (__traits(hasMember, org_allbinary_animation_RotationAnimation.RotationAnimation, "setSequence") && __traits(getOverloads, org_allbinary_animation_RotationAnimation.RotationAnimation, "setSequence").length > 0) alias setSequence = org_allbinary_animation_RotationAnimation.RotationAnimation.setSequence;
    static if (__traits(hasMember, org_allbinary_animation_RotationAnimation.RotationAnimation, "getSequence") && __traits(getOverloads, org_allbinary_animation_RotationAnimation.RotationAnimation, "getSequence").length > 0) alias getSequence = org_allbinary_animation_RotationAnimation.RotationAnimation.getSequence;
    static if (__traits(hasMember, org_allbinary_animation_RotationAnimation.RotationAnimation, "paintXY") && __traits(getOverloads, org_allbinary_animation_RotationAnimation.RotationAnimation, "paintXY").length > 0) alias paintXY = org_allbinary_animation_RotationAnimation.RotationAnimation.paintXY;
    

    this(Image[] originalImageArray, AngleInfo angleInfo, AnimationBehavior animationBehavior)
    {
        super(angleInfo, CircularIndexUtil.createInstance(360 / cast(int) (angleInfo.getAngleIncrementInfo().getAngleIncrement())), animationBehavior);
        this.jfields_ImageArrayBaseRotationAnimation();
        this.originalImageArray = originalImageArray;
        this.setImageArray(this.imageModifierUtil.getImageArray(originalImageArray));
        this.currentImage = this.imageArray[this.circularIndexUtil.getIndex()];
    }
    

    override int getAnimationSize()
    {
        return this.getSize();
    }
    

    override void setAlpha(int alpha)
    {
        if (this.alphaP != alpha) {
            super.setAlpha(alpha);
            this.imageModifierUtil.reset();
            int index = this.circularIndexUtil.getIndex();
            this.imageModifierUtil.setAlpha(this.originalImageArray[index], this.imageArray[index], index, this.alphaP);
        }
    }
    

    override void nextRotation()
    {
        super.nextRotation();
        int index = this.circularIndexUtil.getIndex();
        this.imageModifierUtil.setAlpha(this.originalImageArray[index], this.imageArray[index], index, this.alphaP);
        this.currentImage = this.imageArray[index];
    }
    

    override void previousRotation()
    {
        super.previousRotation();
        int index = this.circularIndexUtil.getIndex();
        this.imageModifierUtil.setAlpha(this.originalImageArray[index], this.imageArray[index], index, this.alphaP);
        this.currentImage = this.imageArray[index];
    }
    

    override void setFrame(int index2)
    {
        super.setFrame(index2);
        int index = this.circularIndexUtil.getIndex();
        this.imageModifierUtil.setAlpha(this.originalImageArray[index], this.imageArray[index], index, this.alphaP);
        this.currentImage = this.imageArray[index];
    }
    

    override void setSequence(int[] sequence)
    {
    }
    

    override int[] getSequence()
    {
        return PrimitiveIntUtil.getArrayInstance();
    }
    

    void setImageArray(Image[] imageArray)
    {
        this.imageArray = imageArray;
        this.totalFrames = cast(int) imageArray.length;
        this.circularIndexUtil = CircularIndexUtil.createInstance(this.totalFrames);
    }
    

    override void paintXY(Graphics graphics, int x, int y)
    {
        graphics.drawImage(this.currentImage, x, y, this.anchor);
    }
    

    void close()
    {
        DisposalUtil disposalUtil = DisposalUtil.getInstance();
        int size2 = cast(int) this.imageArray.length;
        for (int index = 0; index < size2; index++) {
            disposalUtil.disposeImage(this.imageArray[index]);
        }
        int size = cast(int) this.originalImageArray.length;
        for (int index = 0; index < size; index++) {
            disposalUtil.disposeImage(this.originalImageArray[index]);
        }
        disposalUtil.disposeImage(this.currentImage);
    }
    

    void finalize()
    {
        DisposalUtil disposalUtil = DisposalUtil.getInstance();
        int size2 = cast(int) this.imageArray.length;
        for (int index = 0; index < size2; index++) {
            disposalUtil.disposeImage(this.imageArray[index]);
        }
        int size = cast(int) this.originalImageArray.length;
        for (int index = 0; index < size; index++) {
            disposalUtil.disposeImage(this.originalImageArray[index]);
        }
        disposalUtil.disposeImage(this.currentImage);
    }
}

