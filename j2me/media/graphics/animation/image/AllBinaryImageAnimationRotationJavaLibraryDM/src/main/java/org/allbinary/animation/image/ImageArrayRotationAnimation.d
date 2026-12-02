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
module org_allbinary_animation_image_ImageArrayRotationAnimation;

import jall;
static import javax_microedition_lcdui_Image;
static import org_allbinary_animation_AnimationBehavior;
static import org_allbinary_math_AngleInfo;
static import org_allbinary_animation_image_ImageArrayBaseRotationAnimation;
static import org_allbinary_animation_image_ImageArrayRotationAnimationInfo;

class ImageArrayRotationAnimation : org_allbinary_animation_image_ImageArrayBaseRotationAnimation.ImageArrayBaseRotationAnimation
{
    alias Image = javax_microedition_lcdui_Image.Image;
    alias AnimationBehavior = org_allbinary_animation_AnimationBehavior.AnimationBehavior;
    alias AngleInfo = org_allbinary_math_AngleInfo.AngleInfo;
    alias ImageArrayBaseRotationAnimation = org_allbinary_animation_image_ImageArrayBaseRotationAnimation.ImageArrayBaseRotationAnimation;
    alias ImageArrayRotationAnimationInfo = org_allbinary_animation_image_ImageArrayRotationAnimationInfo.ImageArrayRotationAnimationInfo;
    private int expectedTotalFrames;
    static if (__traits(hasMember, org_allbinary_animation_image_ImageArrayBaseRotationAnimation.ImageArrayBaseRotationAnimation, "setImageArray") && __traits(getOverloads, org_allbinary_animation_image_ImageArrayBaseRotationAnimation.ImageArrayBaseRotationAnimation, "setImageArray").length > 0) alias setImageArray = org_allbinary_animation_image_ImageArrayBaseRotationAnimation.ImageArrayBaseRotationAnimation.setImageArray;
    

    static ImageArrayRotationAnimation createAnimation(JObject anyType, AnimationBehavior animationBehavior)
    {
        ImageArrayRotationAnimationInfo imageRotationAnimationInfo = jcast!(ImageArrayRotationAnimationInfo)(anyType);
        return new ImageArrayRotationAnimation(imageRotationAnimationInfo.getImageArray(), imageRotationAnimationInfo.getAngleInfoP(), imageRotationAnimationInfo.getTotalAngle(), animationBehavior);
    }
    

    this(Image[] imageArray, AngleInfo angleInfo, int totalAngle, AnimationBehavior animationBehavior)
    {
        super(imageArray, angleInfo, animationBehavior);
        this.initImageArray(imageArray, angleInfo, totalAngle);
    }
    

    private void initImageArray(Image[] imageArray, AngleInfo angleInfo, int totalAngle)
    {
        this.expectedTotalFrames = totalAngle / cast(int) (this.angleInfo.getAngleIncrementInfo().getAngleIncrement());
        this.angleInfo.adjustAngle(0);
        if (this.expectedTotalFrames != this.getSize()) {
            throw jthrowable(new JException("Wrong Number of Frames"));
        }
    }
    

    override void setImageArray(Image[] imageArray)
    {
        super.setImageArray(imageArray);
        this.angleInfo.adjustAngle(0);
    }
}

