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
module org_allbinary_animation_image_AdjustedImageArrayRotationAnimation;

import jall;
static import javax_microedition_lcdui_Graphics;
static import javax_microedition_lcdui_Image;
static import org_allbinary_animation_AnimationBehavior;
static import org_allbinary_math_AngleInfo;
static import org_allbinary_animation_image_ImageArrayRotationAnimation;
static import org_allbinary_animation_image_ImageArrayRotationAnimationInfo;

//TWB - Adjustments should be done in the resource creation and not at the animation level
class AdjustedImageArrayRotationAnimation : org_allbinary_animation_image_ImageArrayRotationAnimation.ImageArrayRotationAnimation
{
    alias Graphics = javax_microedition_lcdui_Graphics.Graphics;
    alias Image = javax_microedition_lcdui_Image.Image;
    alias AnimationBehavior = org_allbinary_animation_AnimationBehavior.AnimationBehavior;
    alias AngleInfo = org_allbinary_math_AngleInfo.AngleInfo;
    alias ImageArrayRotationAnimation = org_allbinary_animation_image_ImageArrayRotationAnimation.ImageArrayRotationAnimation;
    alias ImageArrayRotationAnimationInfo = org_allbinary_animation_image_ImageArrayRotationAnimationInfo.ImageArrayRotationAnimationInfo;
    private int dx;
    private int dy;
    static if (__traits(hasMember, org_allbinary_animation_image_ImageArrayRotationAnimation.ImageArrayRotationAnimation, "createAnimation") && __traits(getOverloads, org_allbinary_animation_image_ImageArrayRotationAnimation.ImageArrayRotationAnimation, "createAnimation").length > 0) alias createAnimation = org_allbinary_animation_image_ImageArrayRotationAnimation.ImageArrayRotationAnimation.createAnimation;
    static if (__traits(hasMember, org_allbinary_animation_image_ImageArrayRotationAnimation.ImageArrayRotationAnimation, "paintXY") && __traits(getOverloads, org_allbinary_animation_image_ImageArrayRotationAnimation.ImageArrayRotationAnimation, "paintXY").length > 0) alias paintXY = org_allbinary_animation_image_ImageArrayRotationAnimation.ImageArrayRotationAnimation.paintXY;
    static if (__traits(hasMember, org_allbinary_animation_image_ImageArrayRotationAnimation.ImageArrayRotationAnimation, "setDx") && __traits(getOverloads, org_allbinary_animation_image_ImageArrayRotationAnimation.ImageArrayRotationAnimation, "setDx").length > 0) alias setDx = org_allbinary_animation_image_ImageArrayRotationAnimation.ImageArrayRotationAnimation.setDx;
    static if (__traits(hasMember, org_allbinary_animation_image_ImageArrayRotationAnimation.ImageArrayRotationAnimation, "getDx") && __traits(getOverloads, org_allbinary_animation_image_ImageArrayRotationAnimation.ImageArrayRotationAnimation, "getDx").length > 0) alias getDx = org_allbinary_animation_image_ImageArrayRotationAnimation.ImageArrayRotationAnimation.getDx;
    static if (__traits(hasMember, org_allbinary_animation_image_ImageArrayRotationAnimation.ImageArrayRotationAnimation, "setDy") && __traits(getOverloads, org_allbinary_animation_image_ImageArrayRotationAnimation.ImageArrayRotationAnimation, "setDy").length > 0) alias setDy = org_allbinary_animation_image_ImageArrayRotationAnimation.ImageArrayRotationAnimation.setDy;
    static if (__traits(hasMember, org_allbinary_animation_image_ImageArrayRotationAnimation.ImageArrayRotationAnimation, "getDy") && __traits(getOverloads, org_allbinary_animation_image_ImageArrayRotationAnimation.ImageArrayRotationAnimation, "getDy").length > 0) alias getDy = org_allbinary_animation_image_ImageArrayRotationAnimation.ImageArrayRotationAnimation.getDy;
    

    static AdjustedImageArrayRotationAnimation createAdjustedImageArrayRotationAnimationInfo(JObject anyType, AnimationBehavior animationBehavior)
    {
        ImageArrayRotationAnimationInfo imageRotationAnimationInfo = jcast!(ImageArrayRotationAnimationInfo)(anyType);
        return new AdjustedImageArrayRotationAnimation(imageRotationAnimationInfo.getImageArray(), imageRotationAnimationInfo.getAngleInfoP(), imageRotationAnimationInfo.getTotalAngle(), imageRotationAnimationInfo.getDx(), imageRotationAnimationInfo.getDy(), animationBehavior);
    }
    

    static AdjustedImageArrayRotationAnimation createAnimation(Image[] imageArray, AngleInfo angleInfo, int totalAngle, AnimationBehavior animationBehavior)
    {
        return new AdjustedImageArrayRotationAnimation(imageArray, angleInfo, totalAngle, -(imageArray[0].getWidth() >> 2), -(imageArray[0].getHeight() >> 2), animationBehavior);
    }
    

    this(Image[] imageArray, AngleInfo angleInfo, int totalAngle, int dx, int dy, AnimationBehavior animationBehavior)
    {
        super(imageArray, angleInfo, totalAngle, animationBehavior);
        this.init_(dx, dy);
    }
    

    void init_(int dx, int dy)
    {
        this.setDx(dx);
        this.setDy(dy);
    }
    

    override void paintXY(Graphics graphics, int x, int y)
    {
        super.paintXY(graphics, x + this.dx, y + this.dy);
    }
    

    override void setDx(int dx)
    {
        this.dx = dx;
    }
    

    override int getDx()
    {
        return this.dx;
    }
    

    override void setDy(int dy)
    {
        this.dy = dy;
    }
    

    override int getDy()
    {
        return this.dy;
    }
}

