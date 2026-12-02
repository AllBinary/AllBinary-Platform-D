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
module org_allbinary_animation_image_ImageArraySpecialAnimation;

import jall;
static import javax_microedition_lcdui_Graphics;
static import javax_microedition_lcdui_Image;
static import org_allbinary_animation_AnimationBehavior;
static import org_allbinary_animation_special_SpecialAnimationInterface;
static import org_allbinary_graphics_displayable_DisplayInfoSingleton;
static import org_allbinary_time_GameTickTimeDelayHelperFactory;
static import org_allbinary_time_TimeDelayHelper;
static import org_allbinary_animation_image_ImageArrayAnimation;

class ImageArraySpecialAnimation : org_allbinary_animation_image_ImageArrayAnimation.ImageArrayAnimation, org_allbinary_animation_special_SpecialAnimationInterface.SpecialAnimationInterface
{
    alias Graphics = javax_microedition_lcdui_Graphics.Graphics;
    alias Image = javax_microedition_lcdui_Image.Image;
    alias AnimationBehavior = org_allbinary_animation_AnimationBehavior.AnimationBehavior;
    alias SpecialAnimationInterface = org_allbinary_animation_special_SpecialAnimationInterface.SpecialAnimationInterface;
    alias DisplayInfoSingleton = org_allbinary_graphics_displayable_DisplayInfoSingleton.DisplayInfoSingleton;
    alias GameTickTimeDelayHelperFactory = org_allbinary_time_GameTickTimeDelayHelperFactory.GameTickTimeDelayHelperFactory;
    alias TimeDelayHelper = org_allbinary_time_TimeDelayHelper.TimeDelayHelper;
    alias ImageArrayAnimation = org_allbinary_animation_image_ImageArrayAnimation.ImageArrayAnimation;
    private TimeDelayHelper timeDelayHelper;
    private int loopCount = 0;
    private int loopCountTotal = 1;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_ImageArraySpecialAnimation()
{
    this.timeDelayHelper = new TimeDelayHelper(270);
}
    static if (__traits(hasMember, org_allbinary_animation_image_ImageArrayAnimation.ImageArrayAnimation, "reset") && __traits(getOverloads, org_allbinary_animation_image_ImageArrayAnimation.ImageArrayAnimation, "reset").length > 0) alias reset = org_allbinary_animation_image_ImageArrayAnimation.ImageArrayAnimation.reset;
    static if (__traits(hasMember, org_allbinary_animation_image_ImageArrayAnimation.ImageArrayAnimation, "nextFrame") && __traits(getOverloads, org_allbinary_animation_image_ImageArrayAnimation.ImageArrayAnimation, "nextFrame").length > 0) alias nextFrame = org_allbinary_animation_image_ImageArrayAnimation.ImageArrayAnimation.nextFrame;
    static if (__traits(hasMember, org_allbinary_animation_image_ImageArrayAnimation.ImageArrayAnimation, "paintXY") && __traits(getOverloads, org_allbinary_animation_image_ImageArrayAnimation.ImageArrayAnimation, "paintXY").length > 0) alias paintXY = org_allbinary_animation_image_ImageArrayAnimation.ImageArrayAnimation.paintXY;
    

    this(Image[] imageArray, AnimationBehavior animationBehavior)
    {
        super(imageArray, animationBehavior);
        this.jfields_ImageArraySpecialAnimation();
        this.reset();
    }
    

    int getLoopCount()
    {
        return this.loopCount;
    }
    

    void setLastFrame()
    {
        this.circularIndexUtil.setIndex(this.circularIndexUtil.getSize() - 1);
    }
    

    override void reset()
    {
        this.setFrame(this.getSize() - 1);
        this.loopCount = 0;
    }
    

    override void nextFrame()
    {
        if (this.getFrame() > 0) {
            if (this.timeDelayHelper.isTime(GameTickTimeDelayHelperFactory.getInstance().startTime)) {
                this.previousFrame();
                if (this.getFrame() == 0) {
                    this.loopCount++;
                }
            }
        }
    }
    

    bool isComplete()
    {
        if (this.loopCount < this.loopCountTotal || this.getFrame() != 0) {
            return false;
        } else {
            return true;
        }
        return false;
    }
    

    override void paintXY(Graphics graphics, int x, int y)
    {
        x = DisplayInfoSingleton.getInstance().getLastHalfWidth() - (this.getImage(this.circularIndexUtil.getIndex()).getWidth() >> 1);
        y = 5;
        super.paintXY(graphics, x, y);
    }
}

