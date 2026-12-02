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
module org_allbinary_animation_image_ImageBaseRotationAnimation;

import jall;
static import javax_microedition_lcdui_Graphics;
static import javax_microedition_lcdui_Image;
static import org_allbinary_DisposalUtil;
static import org_allbinary_animation_AnimationBehavior;
static import org_allbinary_animation_RotationAnimation;
static import org_allbinary_graphics_Anchor;
static import org_allbinary_logic_math_PrimitiveIntUtil;
static import org_allbinary_math_AngleInfo;
static import org_allbinary_util_CircularIndexUtil;

class ImageBaseRotationAnimation : org_allbinary_animation_RotationAnimation.RotationAnimation
{
    alias Graphics = javax_microedition_lcdui_Graphics.Graphics;
    alias Image = javax_microedition_lcdui_Image.Image;
    alias DisposalUtil = org_allbinary_DisposalUtil.DisposalUtil;
    alias AnimationBehavior = org_allbinary_animation_AnimationBehavior.AnimationBehavior;
    alias RotationAnimation = org_allbinary_animation_RotationAnimation.RotationAnimation;
    alias Anchor = org_allbinary_graphics_Anchor.Anchor;
    alias PrimitiveIntUtil = org_allbinary_logic_math_PrimitiveIntUtil.PrimitiveIntUtil;
    alias AngleInfo = org_allbinary_math_AngleInfo.AngleInfo;
    alias CircularIndexUtil = org_allbinary_util_CircularIndexUtil.CircularIndexUtil;
    private Image image;
    int anchor;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_ImageBaseRotationAnimation()
{
    this.anchor = Anchor.TOP_LEFT;
}
    static if (__traits(hasMember, org_allbinary_animation_RotationAnimation.RotationAnimation, "getAnimationSize") && __traits(getOverloads, org_allbinary_animation_RotationAnimation.RotationAnimation, "getAnimationSize").length > 0) alias getAnimationSize = org_allbinary_animation_RotationAnimation.RotationAnimation.getAnimationSize;
    static if (__traits(hasMember, org_allbinary_animation_RotationAnimation.RotationAnimation, "setSequence") && __traits(getOverloads, org_allbinary_animation_RotationAnimation.RotationAnimation, "setSequence").length > 0) alias setSequence = org_allbinary_animation_RotationAnimation.RotationAnimation.setSequence;
    static if (__traits(hasMember, org_allbinary_animation_RotationAnimation.RotationAnimation, "getSequence") && __traits(getOverloads, org_allbinary_animation_RotationAnimation.RotationAnimation, "getSequence").length > 0) alias getSequence = org_allbinary_animation_RotationAnimation.RotationAnimation.getSequence;
    static if (__traits(hasMember, org_allbinary_animation_RotationAnimation.RotationAnimation, "paintXY") && __traits(getOverloads, org_allbinary_animation_RotationAnimation.RotationAnimation, "paintXY").length > 0) alias paintXY = org_allbinary_animation_RotationAnimation.RotationAnimation.paintXY;
    static if (__traits(hasMember, org_allbinary_animation_RotationAnimation.RotationAnimation, "getWidth") && __traits(getOverloads, org_allbinary_animation_RotationAnimation.RotationAnimation, "getWidth").length > 0) alias getWidth = org_allbinary_animation_RotationAnimation.RotationAnimation.getWidth;
    static if (__traits(hasMember, org_allbinary_animation_RotationAnimation.RotationAnimation, "getHeight") && __traits(getOverloads, org_allbinary_animation_RotationAnimation.RotationAnimation, "getHeight").length > 0) alias getHeight = org_allbinary_animation_RotationAnimation.RotationAnimation.getHeight;
    

    this(Image image, AngleInfo angleInfo, short totalAngle, AnimationBehavior animationBehavior)
    {
        super(angleInfo, CircularIndexUtil.createInstance(totalAngle / angleInfo.getAngleIncrementInfo().getAngleIncrement()), animationBehavior);
        this.jfields_ImageBaseRotationAnimation();
        this.image = image;
    }
    

    override int getAnimationSize()
    {
        return this.getSize();
    }
    

    override void setSequence(int[] sequence)
    {
    }
    

    override int[] getSequence()
    {
        return PrimitiveIntUtil.getArrayInstance();
    }
    

    override void paintXY(Graphics graphics, int x, int y)
    {
        graphics.drawImage(this.image, x, y, this.anchor);
    }
    

    Image getImage()
    {
        return this.image;
    }
    

    override int getWidth()
    {
        return this.image.getWidth();
    }
    

    override int getHeight()
    {
        return this.image.getHeight();
    }
    

    void close()
    {
        DisposalUtil.getInstance().disposeImage(this.image);
    }
    

    void finalize()
    {
        DisposalUtil.getInstance().disposeImage(this.image);
    }
}

