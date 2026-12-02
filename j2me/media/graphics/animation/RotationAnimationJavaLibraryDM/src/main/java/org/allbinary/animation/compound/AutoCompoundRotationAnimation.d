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
module org_allbinary_animation_compound_AutoCompoundRotationAnimation;

import jall;
static import javax_microedition_khronos_opengles_GL;
static import javax_microedition_lcdui_Graphics;
static import org_allbinary_animation_AnimationBehavior;
static import org_allbinary_animation_IndexedAnimation;
static import org_allbinary_animation_RotationAnimation;
static import org_allbinary_direction_Direction;
static import org_allbinary_logic_math_PrimitiveIntUtil;
static import org_allbinary_math_Angle;
static import org_allbinary_math_AngleFactory;
static import org_allbinary_math_AngleInfo;
static import org_allbinary_util_CircularIndexUtil;
static import org_allbinary_animation_compound_CompoundAnimationInterface;

class AutoCompoundRotationAnimation : org_allbinary_animation_RotationAnimation.RotationAnimation, org_allbinary_animation_compound_CompoundAnimationInterface.CompoundAnimationInterface
{
    alias GL = javax_microedition_khronos_opengles_GL.GL;
    alias Graphics = javax_microedition_lcdui_Graphics.Graphics;
    alias AnimationBehavior = org_allbinary_animation_AnimationBehavior.AnimationBehavior;
    alias IndexedAnimation = org_allbinary_animation_IndexedAnimation.IndexedAnimation;
    alias RotationAnimation = org_allbinary_animation_RotationAnimation.RotationAnimation;
    alias Direction = org_allbinary_direction_Direction.Direction;
    alias PrimitiveIntUtil = org_allbinary_logic_math_PrimitiveIntUtil.PrimitiveIntUtil;
    alias Angle = org_allbinary_math_Angle.Angle;
    alias AngleFactory = org_allbinary_math_AngleFactory.AngleFactory;
    alias AngleInfo = org_allbinary_math_AngleInfo.AngleInfo;
    alias CircularIndexUtil = org_allbinary_util_CircularIndexUtil.CircularIndexUtil;
    alias CompoundAnimationInterface = org_allbinary_animation_compound_CompoundAnimationInterface.CompoundAnimationInterface;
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
        this.circularIndexUtil = CircularIndexUtil.createInstance(cast(int) this.animationInterfaceArray.length);
    }
    

    override void setFrame(int index)
    {
        this.animationInterfaceArray[this.circularIndexUtil.getIndex()].setFrame(index);
    }
    

    override int getFrame()
    {
        return this.animationInterfaceArray[this.circularIndexUtil.getIndex()].getFrame();
    }
    

    override int getAnimationSize()
    {
        return this.animationInterfaceArray[this.circularIndexUtil.getIndex()].getAnimationSize();
    }
    

    override int getSize()
    {
        return this.animationInterfaceArray[this.circularIndexUtil.getIndex()].getSize();
    }
    

    override void previousFrame()
    {
        this.circularIndexUtil.previous();
        this.animationInterfaceArray[this.circularIndexUtil.getIndex()].previousFrame();
    }
    

    override void nextFrame()
    {
        this.circularIndexUtil.next();
        this.animationInterfaceArray[this.circularIndexUtil.getIndex()].nextFrame();
    }
    

    override void previousRotation()
    {
        this.animationInterfaceArray[this.circularIndexUtil.getIndex()].previousRotation();
    }
    

    override void nextRotation()
    {
        this.animationInterfaceArray[this.circularIndexUtil.getIndex()].nextRotation();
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
        this.animationInterfaceArray[this.circularIndexUtil.getIndex()].paintXY(graphics, x, y);
    }
    

    override void paintThreedXYZ(Graphics graphics, int x, int y, int z)
    {
        this.animationInterfaceArray[this.circularIndexUtil.getIndex()].paintThreedXYZ(graphics, x, y, z);
    }
    

    IndexedAnimation getCurrentAnimation()
    {
        return this.animationInterfaceArray[this.circularIndexUtil.getIndex()];
    }
    

    void nextAnimation()
    {
        int frame = this.getFrame();
        this.circularIndexUtil.next();
        this.setFrame(frame);
    }
    

    void previousAnimation()
    {
        int frame = this.getFrame();
        this.circularIndexUtil.previous();
        this.setFrame(frame);
    }
    

    void setAnimation(int index)
    {
        int frame = this.getFrame();
        this.circularIndexUtil.setIndex(index);
        this.setFrame(frame);
    }
    

    override void setFrameByDirection(Direction direction)
    {
        this.animationInterfaceArray[this.circularIndexUtil.getIndex()].setFrameByDirection(direction);
    }
    

    override void setFrameToAngle(Angle angle)
    {
        this.animationInterfaceArray[this.circularIndexUtil.getIndex()].setFrameToAngle(angle);
    }
    

    override void adjustFrameToAngle(Angle newAngle)
    {
        this.adjustFrame(newAngle.getValue());
    }
    

    override void adjustFrame(short angle)
    {
        this.animationInterfaceArray[this.circularIndexUtil.getIndex()].adjustFrame(angle);
    }
    

    override AngleInfo getAngleInfoP()
    {
        return this.animationInterfaceArray[this.circularIndexUtil.getIndex()].getAngleInfoP();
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

