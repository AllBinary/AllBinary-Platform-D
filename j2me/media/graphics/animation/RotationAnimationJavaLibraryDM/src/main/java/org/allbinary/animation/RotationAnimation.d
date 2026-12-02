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
module org_allbinary_animation_RotationAnimation;

import jall;
static import org_allbinary_direction_Direction;
static import org_allbinary_direction_DirectionUtil;
static import org_allbinary_logic_string_StringMaker;
static import org_allbinary_math_Angle;
static import org_allbinary_math_AngleInfo;
static import org_allbinary_math_FrameUtil;
static import org_allbinary_util_CircularIndexUtil;
static import org_allbinary_animation_IndexedAnimation;
static import org_allbinary_animation_RotationAnimationInterface;
static import org_allbinary_animation_AnimationBehavior;

class RotationAnimation : org_allbinary_animation_IndexedAnimation.IndexedAnimation, org_allbinary_animation_RotationAnimationInterface.RotationAnimationInterface
{
    alias Direction = org_allbinary_direction_Direction.Direction;
    alias DirectionUtil = org_allbinary_direction_DirectionUtil.DirectionUtil;
    alias StringMaker = org_allbinary_logic_string_StringMaker.StringMaker;
    alias Angle = org_allbinary_math_Angle.Angle;
    alias AngleInfo = org_allbinary_math_AngleInfo.AngleInfo;
    alias FrameUtil = org_allbinary_math_FrameUtil.FrameUtil;
    alias CircularIndexUtil = org_allbinary_util_CircularIndexUtil.CircularIndexUtil;
    alias IndexedAnimation = org_allbinary_animation_IndexedAnimation.IndexedAnimation;
    alias RotationAnimationInterface = org_allbinary_animation_RotationAnimationInterface.RotationAnimationInterface;
    alias AnimationBehavior = org_allbinary_animation_AnimationBehavior.AnimationBehavior;
    FrameUtil frameUtil;
    DirectionUtil directionUtil;
    AngleInfo angleInfo;
    CircularIndexUtil circularIndexUtil;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_RotationAnimation()
{
    this.frameUtil = FrameUtil.getInstance();
    this.directionUtil = DirectionUtil.getInstance();
}
    static if (__traits(hasMember, org_allbinary_animation_IndexedAnimation.IndexedAnimation, "setFrame") && __traits(getOverloads, org_allbinary_animation_IndexedAnimation.IndexedAnimation, "setFrame").length > 0) alias setFrame = org_allbinary_animation_IndexedAnimation.IndexedAnimation.setFrame;
    static if (__traits(hasMember, org_allbinary_animation_IndexedAnimation.IndexedAnimation, "getFrame") && __traits(getOverloads, org_allbinary_animation_IndexedAnimation.IndexedAnimation, "getFrame").length > 0) alias getFrame = org_allbinary_animation_IndexedAnimation.IndexedAnimation.getFrame;
    static if (__traits(hasMember, org_allbinary_animation_IndexedAnimation.IndexedAnimation, "getSize") && __traits(getOverloads, org_allbinary_animation_IndexedAnimation.IndexedAnimation, "getSize").length > 0) alias getSize = org_allbinary_animation_IndexedAnimation.IndexedAnimation.getSize;
    

    this(AngleInfo angleInfo, CircularIndexUtil circularIndexUtil, AnimationBehavior animationBehavior)
    {
        super(animationBehavior);
        this.jfields_RotationAnimation();
        this.angleInfo = angleInfo;
        this.circularIndexUtil = circularIndexUtil;
    }
    

    void nextRotationX()
    {
    }
    

    void previousRotationX()
    {
    }
    

    void nextRotation()
    {
        this.angleInfo.adjustAngle(this.circularIndexUtil.next());
    }
    

    void previousRotation()
    {
        this.angleInfo.adjustAngle(this.circularIndexUtil.previous());
    }
    

    void nextRotationZ()
    {
    }
    

    void previousRotationZ()
    {
    }
    

    override void setFrame(int index)
    {
        this.circularIndexUtil.setIndex(index);
        int newFrame = this.circularIndexUtil.getIndex();
        this.angleInfo.adjustAngle(newFrame);
    }
    

    void setFrameByDirection(Direction direction)
    {
        Angle angle = this.directionUtil.getFrameAngle(direction);
        this.adjustFrameToAngle(angle);
    }
    

    void setFrameToAngle(Angle angle)
    {
        this.adjustFrameToAngle(angle);
    }
    

    void adjustFrameToAngle(Angle angle)
    {
        this.adjustFrame(angle.getValue());
    }
    

    void adjustFrame(short angle)
    {
        this.setFrame(this.frameUtil.getFrameForAngle(angle, cast(int) (this.angleInfo.getAngleIncrementInfo().getAngleIncrement())));
    }
    

    override int getFrame()
    {
        return this.circularIndexUtil.getIndex();
    }
    

    override int getSize()
    {
        return this.circularIndexUtil.getSize();
    }
    

    AngleInfo getAngleInfoP()
    {
        return this.angleInfo;
    }
    

    override string toString()
    {
        return jstr(new StringMaker().append(super.toString()).append("circularIndexUtil: ").append(jstr(this.circularIndexUtil)).append("angleInfo: ").append(jstr(this.angleInfo)));
    }
}

