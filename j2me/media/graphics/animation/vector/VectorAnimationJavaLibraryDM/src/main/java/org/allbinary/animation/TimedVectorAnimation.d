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
module org_allbinary_animation_TimedVectorAnimation;

import jall;
static import org_allbinary_graphics_color_BasicColor;
static import org_allbinary_time_GameTickTimeDelayHelperFactory;
static import org_allbinary_time_TimeDelayHelper;
static import org_allbinary_animation_VectorAnimation;
static import org_allbinary_animation_AnimationBehavior;

class TimedVectorAnimation : org_allbinary_animation_VectorAnimation.VectorAnimation
{
    alias BasicColor = org_allbinary_graphics_color_BasicColor.BasicColor;
    alias GameTickTimeDelayHelperFactory = org_allbinary_time_GameTickTimeDelayHelperFactory.GameTickTimeDelayHelperFactory;
    alias TimeDelayHelper = org_allbinary_time_TimeDelayHelper.TimeDelayHelper;
    alias VectorAnimation = org_allbinary_animation_VectorAnimation.VectorAnimation;
    alias AnimationBehavior = org_allbinary_animation_AnimationBehavior.AnimationBehavior;
    private TimeDelayHelper timeElapsedHelper;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_TimedVectorAnimation()
{
    this.timeElapsedHelper = new TimeDelayHelper(200);
}
    static if (__traits(hasMember, org_allbinary_animation_VectorAnimation.VectorAnimation, "nextFrame") && __traits(getOverloads, org_allbinary_animation_VectorAnimation.VectorAnimation, "nextFrame").length > 0) alias nextFrame = org_allbinary_animation_VectorAnimation.VectorAnimation.nextFrame;
    

    this(int[][][] currentPoints, BasicColor basicColor, AnimationBehavior animationBehavior)
    {
        super(currentPoints, basicColor, animationBehavior);
        this.jfields_TimedVectorAnimation();
    }
    

    override void nextFrame()
    {
        if (this.timeElapsedHelper.isTime(GameTickTimeDelayHelperFactory.getInstance().startTime)) {
            super.nextFrame();
        }
    }
}

