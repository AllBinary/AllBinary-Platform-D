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
module org_allbinary_animation_compound_SimultaneousCompoundRotationAnimation;

import jall;
static import javax_microedition_khronos_opengles_GL;
static import javax_microedition_lcdui_Graphics;
static import org_allbinary_animation_AnimationBehavior;
static import org_allbinary_animation_RotationAnimation;
static import org_allbinary_direction_Direction;
static import org_allbinary_logic_math_PrimitiveIntUtil;
static import org_allbinary_math_Angle;
static import org_allbinary_math_AngleFactory;
static import org_allbinary_math_AngleInfo;
static import org_allbinary_util_CircularIndexUtil;

class SimultaneousCompoundRotationAnimation : org_allbinary_animation_RotationAnimation.RotationAnimation
{
    alias GL = javax_microedition_khronos_opengles_GL.GL;
    alias Graphics = javax_microedition_lcdui_Graphics.Graphics;
    alias AnimationBehavior = org_allbinary_animation_AnimationBehavior.AnimationBehavior;
    alias RotationAnimation = org_allbinary_animation_RotationAnimation.RotationAnimation;
    alias Direction = org_allbinary_direction_Direction.Direction;
    alias PrimitiveIntUtil = org_allbinary_logic_math_PrimitiveIntUtil.PrimitiveIntUtil;
    alias Angle = org_allbinary_math_Angle.Angle;
    alias AngleFactory = org_allbinary_math_AngleFactory.AngleFactory;
    alias AngleInfo = org_allbinary_math_AngleInfo.AngleInfo;
    alias CircularIndexUtil = org_allbinary_util_CircularIndexUtil.CircularIndexUtil;
    private RotationAnimation[] animationInterfaceArray;
    static if (__traits(hasMember, org_allbinary_animation_RotationAnimation.RotationAnimation, "setFrame") && __traits(getOverloads, org_allbinary_animation_RotationAnimation.RotationAnimation, "setFrame").length > 0) alias setFrame = org_allbinary_animation_RotationAnimation.RotationAnimation.setFrame;
    static if (__traits(hasMember, org_allbinary_animation_RotationAnimation.RotationAnimation, "getFrame") && __traits(getOverloads, org_allbinary_animation_RotationAnimation.RotationAnimation, "getFrame").length > 0) alias getFrame = org_allbinary_animation_RotationAnimation.RotationAnimation.getFrame;
    static if (__traits(hasMember, org_allbinary_animation_RotationAnimation.RotationAnimation, "getAnimationSize") && __traits(getOverloads, org_allbinary_animation_RotationAnimation.RotationAnimation, "getAnimationSize").length > 0) alias getAnimationSize = org_allbinary_animation_RotationAnimation.RotationAnimation.getAnimationSize;
    static if (__traits(hasMember, org_allbinary_animation_RotationAnimation.RotationAnimation, "getSize") && __traits(getOverloads, org_allbinary_animation_RotationAnimation.RotationAnimation, "getSize").length > 0) alias getSize = org_allbinary_animation_RotationAnimation.RotationAnimation.getSize;
    static if (__traits(hasMember, org_allbinary_animation_RotationAnimation.RotationAnimation, "previousFrame") && __traits(getOverloads, org_allbinary_animation_RotationAnimation.RotationAnimation, "previousFrame").length > 0) alias previousFrame = org_allbinary_animation_RotationAnimation.RotationAnimation.previousFrame;
    static if (__traits(hasMember, org_allbinary_animation_RotationAnimation.RotationAnimation, "nextFrame") && __traits(getOverloads, org_allbinary_animation_RotationAnimation.RotationAnimation, "nextFrame").length > 0) alias nextFrame = org_allbinary_animation_RotationAnimation.RotationAnimation.nextFrame;
    static if (__traits(hasMember, org_allbinary_animation_RotationAnimation.RotationAnimation, "previousRotation") && __traits(getOverloads, org_allbinary_animation_RotationAnimation.RotationAnimation, "previousRotation").length > 0) alias previousRotation = org_allbinary_animation_RotationAnimation.RotationAnimation.previousRotation;
    static if (__traits(hasMember, org_allbinary_animation_RotationAnimation.RotationAnimation, "nextRotation") && __traits(getOverloads, org_allbinary_animation_RotationAnimation.RotationAnimation, "nextRotation").length > 0) alias nextRotation = org_allbinary_animation_RotationAnimation.RotationAnimation.nextRotation;
    static if (__traits(hasMember, org_allbinary_animation_RotationAnimation.RotationAnimation, "setSequence") && __traits(getOverloads, org_allbinary_animation_RotationAnimation.RotationAnimation, "setSequence").length > 0) alias setSequence = org_allbinary_animation_RotationAnimation.RotationAnimation.setSequence;
    static if (__traits(hasMember, org_allbinary_animation_RotationAnimation.RotationAnimation, "getSequence") && __traits(getOverloads, org_allbinary_animation_RotationAnimation.RotationAnimation, "getSequence").length > 0) alias getSequence = org_allbinary_animation_RotationAnimation.RotationAnimation.getSequence;
    static if (__traits(hasMember, org_allbinary_animation_RotationAnimation.RotationAnimation, "paintXY") && __traits(getOverloads, org_allbinary_animation_RotationAnimation.RotationAnimation, "paintXY").length > 0) alias paintXY = org_allbinary_animation_RotationAnimation.RotationAnimation.paintXY;
    static if (__traits(hasMember, org_allbinary_animation_RotationAnimation.RotationAnimation, "paintThreedXYZ") && __traits(getOverloads, org_allbinary_animation_RotationAnimation.RotationAnimation, "paintThreedXYZ").length > 0) alias paintThreedXYZ = org_allbinary_animation_RotationAnimation.RotationAnimation.paintThreedXYZ;
    static if (__traits(hasMember, org_allbinary_animation_RotationAnimation.RotationAnimation, "setFrameByDirection") && __traits(getOverloads, org_allbinary_animation_RotationAnimation.RotationAnimation, "setFrameByDirection").length > 0) alias setFrameByDirection = org_allbinary_animation_RotationAnimation.RotationAnimation.setFrameByDirection;
    static if (__traits(hasMember, org_allbinary_animation_RotationAnimation.RotationAnimation, "setFrameToAngle") && __traits(getOverloads, org_allbinary_animation_RotationAnimation.RotationAnimation, "setFrameToAngle").length > 0) alias setFrameToAngle = org_allbinary_animation_RotationAnimation.RotationAnimation.setFrameToAngle;
    static if (__traits(hasMember, org_allbinary_animation_RotationAnimation.RotationAnimation, "adjustFrameToAngle") && __traits(getOverloads, org_allbinary_animation_RotationAnimation.RotationAnimation, "adjustFrameToAngle").length > 0) alias adjustFrameToAngle = org_allbinary_animation_RotationAnimation.RotationAnimation.adjustFrameToAngle;
    static if (__traits(hasMember, org_allbinary_animation_RotationAnimation.RotationAnimation, "adjustFrame") && __traits(getOverloads, org_allbinary_animation_RotationAnimation.RotationAnimation, "adjustFrame").length > 0) alias adjustFrame = org_allbinary_animation_RotationAnimation.RotationAnimation.adjustFrame;
    static if (__traits(hasMember, org_allbinary_animation_RotationAnimation.RotationAnimation, "getAngleInfoP") && __traits(getOverloads, org_allbinary_animation_RotationAnimation.RotationAnimation, "getAngleInfoP").length > 0) alias getAngleInfoP = org_allbinary_animation_RotationAnimation.RotationAnimation.getAngleInfoP;
    static if (__traits(hasMember, org_allbinary_animation_RotationAnimation.RotationAnimation, "set") && __traits(getOverloads, org_allbinary_animation_RotationAnimation.RotationAnimation, "set").length > 0) alias set = org_allbinary_animation_RotationAnimation.RotationAnimation.set;
    

    this(RotationAnimation[] animationInterfaceArray, AnimationBehavior animationBehavior)
    {
        super(AngleInfo.getInstance(AngleFactory.getInstance().QUARTER_TOTAL_ANGLE), CircularIndexUtil.createInstance(4), animationBehavior);
        this.animationInterfaceArray = animationInterfaceArray;
    }
    

    override void setFrame(int frameIndex)
    {
        for (int index = cast(int) this.animationInterfaceArray.length; --index >= 0; ) {
            this.animationInterfaceArray[index].setFrame(frameIndex);
        }
    }
    

    override int getFrame()
    {
        return this.animationInterfaceArray[0].getFrame();
    }
    

    override int getAnimationSize()
    {
        return this.animationInterfaceArray[0].getAnimationSize();
    }
    

    override int getSize()
    {
        return this.animationInterfaceArray[0].getSize();
    }
    

    override void previousFrame()
    {
        for (int index = cast(int) this.animationInterfaceArray.length; --index >= 0; ) {
            this.animationInterfaceArray[index].previousFrame();
        }
    }
    

    override void nextFrame()
    {
        for (int index = cast(int) this.animationInterfaceArray.length; --index >= 0; ) {
            this.animationInterfaceArray[index].nextFrame();
        }
    }
    

    override void previousRotation()
    {
        for (int index = cast(int) this.animationInterfaceArray.length; --index >= 0; ) {
            this.animationInterfaceArray[index].previousRotation();
        }
    }
    

    override void nextRotation()
    {
        for (int index = cast(int) this.animationInterfaceArray.length; --index >= 0; ) {
            this.animationInterfaceArray[index].nextRotation();
        }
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
        for (int index = cast(int) this.animationInterfaceArray.length; --index >= 0; ) {
            this.animationInterfaceArray[index].paintXY(graphics, x, y);
        }
    }
    

    override void paintThreedXYZ(Graphics graphics, int x, int y, int z)
    {
        for (int index = cast(int) this.animationInterfaceArray.length; --index >= 0; ) {
            this.animationInterfaceArray[index].paintThreedXYZ(graphics, x, y, z);
        }
    }
    

    override void setFrameByDirection(Direction direction)
    {
        for (int index = cast(int) this.animationInterfaceArray.length; --index >= 0; ) {
            this.animationInterfaceArray[index].setFrameByDirection(direction);
        }
    }
    

    override void setFrameToAngle(Angle angle)
    {
        for (int index = cast(int) this.animationInterfaceArray.length; --index >= 0; ) {
            this.animationInterfaceArray[index].setFrameToAngle(angle);
        }
    }
    

    override void adjustFrameToAngle(Angle newAngle)
    {
        this.adjustFrame(newAngle.getValue());
    }
    

    override void adjustFrame(short angle)
    {
        for (int index = cast(int) this.animationInterfaceArray.length; --index >= 0; ) {
            this.animationInterfaceArray[index].adjustFrame(angle);
        }
    }
    

    override AngleInfo getAngleInfoP()
    {
        return this.animationInterfaceArray[0].getAngleInfoP();
    }
    

    RotationAnimation[] getAnimationInterfaceArray()
    {
        return this.animationInterfaceArray;
    }
    

    void setAnimationInterfaceArray(RotationAnimation[] animationInterfaceArray)
    {
        this.animationInterfaceArray = animationInterfaceArray;
    }
    

    override void set(GL gl)
    {
        for (int index = cast(int) this.animationInterfaceArray.length; --index >= 0; ) {
            this.animationInterfaceArray[index].set(gl);
        }
    }
}

