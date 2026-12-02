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
module org_allbinary_animation_VectorRotationAnimation;

import jall;
static import org_allbinary_direction_Direction;
static import org_allbinary_graphics_color_BasicColor;
static import org_allbinary_math_Angle;
static import org_allbinary_math_AngleFactory;
static import org_allbinary_math_AngleInfo;
static import org_allbinary_animation_VectorBaseRotationAnimation;
static import org_allbinary_animation_AnimationBehavior;

class VectorRotationAnimation : org_allbinary_animation_VectorBaseRotationAnimation.VectorBaseRotationAnimation
{
    alias Direction = org_allbinary_direction_Direction.Direction;
    alias BasicColor = org_allbinary_graphics_color_BasicColor.BasicColor;
    alias Angle = org_allbinary_math_Angle.Angle;
    alias AngleFactory = org_allbinary_math_AngleFactory.AngleFactory;
    alias AngleInfo = org_allbinary_math_AngleInfo.AngleInfo;
    alias VectorBaseRotationAnimation = org_allbinary_animation_VectorBaseRotationAnimation.VectorBaseRotationAnimation;
    alias AnimationBehavior = org_allbinary_animation_AnimationBehavior.AnimationBehavior;
    static if (__traits(hasMember, org_allbinary_animation_VectorBaseRotationAnimation.VectorBaseRotationAnimation, "setFrameByDirection") && __traits(getOverloads, org_allbinary_animation_VectorBaseRotationAnimation.VectorBaseRotationAnimation, "setFrameByDirection").length > 0) alias setFrameByDirection = org_allbinary_animation_VectorBaseRotationAnimation.VectorBaseRotationAnimation.setFrameByDirection;
    static if (__traits(hasMember, org_allbinary_animation_VectorBaseRotationAnimation.VectorBaseRotationAnimation, "setFrameToAngle") && __traits(getOverloads, org_allbinary_animation_VectorBaseRotationAnimation.VectorBaseRotationAnimation, "setFrameToAngle").length > 0) alias setFrameToAngle = org_allbinary_animation_VectorBaseRotationAnimation.VectorBaseRotationAnimation.setFrameToAngle;
    static if (__traits(hasMember, org_allbinary_animation_VectorBaseRotationAnimation.VectorBaseRotationAnimation, "setFrame") && __traits(getOverloads, org_allbinary_animation_VectorBaseRotationAnimation.VectorBaseRotationAnimation, "setFrame").length > 0) alias setFrame = org_allbinary_animation_VectorBaseRotationAnimation.VectorBaseRotationAnimation.setFrame;
    static if (__traits(hasMember, org_allbinary_animation_VectorBaseRotationAnimation.VectorBaseRotationAnimation, "adjustFrame") && __traits(getOverloads, org_allbinary_animation_VectorBaseRotationAnimation.VectorBaseRotationAnimation, "adjustFrame").length > 0) alias adjustFrame = org_allbinary_animation_VectorBaseRotationAnimation.VectorBaseRotationAnimation.adjustFrame;
    static if (__traits(hasMember, org_allbinary_animation_VectorBaseRotationAnimation.VectorBaseRotationAnimation, "adjustFrameToAngle") && __traits(getOverloads, org_allbinary_animation_VectorBaseRotationAnimation.VectorBaseRotationAnimation, "adjustFrameToAngle").length > 0) alias adjustFrameToAngle = org_allbinary_animation_VectorBaseRotationAnimation.VectorBaseRotationAnimation.adjustFrameToAngle;
    

    this(int[][][] currentPoints, BasicColor basicColor, AnimationBehavior animationBehavior)
    {
        super(AngleInfo.getInstance(cast(short) ((cast(int) (AngleFactory.getInstance().TOTAL_ANGLE) / cast(int) currentPoints.length))), currentPoints, basicColor, animationBehavior);
        this.angleInfo.adjustAngle(this.getFrame());
    }
    

    override void setFrameByDirection(Direction direction)
    {
        Angle angle = this.directionUtil.getFrameAngle(direction);
        this.adjustFrameToAngle(angle);
    }
    

    override void setFrameToAngle(Angle angle)
    {
        this.adjustFrameToAngle(angle);
    }
    

    override void setFrame(int index)
    {
        super.setFrame(index);
        this.angleInfo.adjustAngle(this.getFrame());
    }
    

    override void adjustFrame(short newAngle)
    {
        this.setFrame(this.frameUtil.getFrameForAngle(newAngle, cast(int) (this.angleInfo.getAngleIncrementInfo().getAngleIncrement())));
    }
    

    override void adjustFrameToAngle(Angle newAngle)
    {
        this.adjustFrame(newAngle.getValue());
    }
}

