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
module org_allbinary_animation_VectorBaseRotationAnimation;

import jall;
static import javax_microedition_lcdui_Graphics;
static import org_allbinary_graphics_color_BasicColor;
static import org_allbinary_logic_NullUtil;
static import org_allbinary_logic_math_PrimitiveIntUtil;
static import org_allbinary_math_AngleInfo;
static import org_allbinary_util_CircularIndexUtil;
static import org_allbinary_animation_RotationAnimation;
static import org_allbinary_animation_VectorAnimationInterface;
static import org_allbinary_animation_AnimationBehavior;

class VectorBaseRotationAnimation : org_allbinary_animation_RotationAnimation.RotationAnimation, org_allbinary_animation_VectorAnimationInterface.VectorAnimationInterface
{
    alias Graphics = javax_microedition_lcdui_Graphics.Graphics;
    alias BasicColor = org_allbinary_graphics_color_BasicColor.BasicColor;
    alias NullUtil = org_allbinary_logic_NullUtil.NullUtil;
    alias PrimitiveIntUtil = org_allbinary_logic_math_PrimitiveIntUtil.PrimitiveIntUtil;
    alias AngleInfo = org_allbinary_math_AngleInfo.AngleInfo;
    alias CircularIndexUtil = org_allbinary_util_CircularIndexUtil.CircularIndexUtil;
    alias RotationAnimation = org_allbinary_animation_RotationAnimation.RotationAnimation;
    alias VectorAnimationInterface = org_allbinary_animation_VectorAnimationInterface.VectorAnimationInterface;
    alias AnimationBehavior = org_allbinary_animation_AnimationBehavior.AnimationBehavior;
    private int[][][] currentPoints;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_VectorBaseRotationAnimation()
{
    this.currentPoints = NullUtil.getInstance().NULL_INT_ARRAY_ARRAY_ARRAY;
}
    static if (__traits(hasMember, org_allbinary_animation_RotationAnimation.RotationAnimation, "getAnimationSize") && __traits(getOverloads, org_allbinary_animation_RotationAnimation.RotationAnimation, "getAnimationSize").length > 0) alias getAnimationSize = org_allbinary_animation_RotationAnimation.RotationAnimation.getAnimationSize;
    static if (__traits(hasMember, org_allbinary_animation_RotationAnimation.RotationAnimation, "getFrame") && __traits(getOverloads, org_allbinary_animation_RotationAnimation.RotationAnimation, "getFrame").length > 0) alias getFrame = org_allbinary_animation_RotationAnimation.RotationAnimation.getFrame;
    static if (__traits(hasMember, org_allbinary_animation_RotationAnimation.RotationAnimation, "setFrame") && __traits(getOverloads, org_allbinary_animation_RotationAnimation.RotationAnimation, "setFrame").length > 0) alias setFrame = org_allbinary_animation_RotationAnimation.RotationAnimation.setFrame;
    static if (__traits(hasMember, org_allbinary_animation_RotationAnimation.RotationAnimation, "nextFrame") && __traits(getOverloads, org_allbinary_animation_RotationAnimation.RotationAnimation, "nextFrame").length > 0) alias nextFrame = org_allbinary_animation_RotationAnimation.RotationAnimation.nextFrame;
    static if (__traits(hasMember, org_allbinary_animation_RotationAnimation.RotationAnimation, "previousFrame") && __traits(getOverloads, org_allbinary_animation_RotationAnimation.RotationAnimation, "previousFrame").length > 0) alias previousFrame = org_allbinary_animation_RotationAnimation.RotationAnimation.previousFrame;
    static if (__traits(hasMember, org_allbinary_animation_RotationAnimation.RotationAnimation, "getSize") && __traits(getOverloads, org_allbinary_animation_RotationAnimation.RotationAnimation, "getSize").length > 0) alias getSize = org_allbinary_animation_RotationAnimation.RotationAnimation.getSize;
    static if (__traits(hasMember, org_allbinary_animation_RotationAnimation.RotationAnimation, "setSequence") && __traits(getOverloads, org_allbinary_animation_RotationAnimation.RotationAnimation, "setSequence").length > 0) alias setSequence = org_allbinary_animation_RotationAnimation.RotationAnimation.setSequence;
    static if (__traits(hasMember, org_allbinary_animation_RotationAnimation.RotationAnimation, "getSequence") && __traits(getOverloads, org_allbinary_animation_RotationAnimation.RotationAnimation, "getSequence").length > 0) alias getSequence = org_allbinary_animation_RotationAnimation.RotationAnimation.getSequence;
    static if (__traits(hasMember, org_allbinary_animation_RotationAnimation.RotationAnimation, "paintXY") && __traits(getOverloads, org_allbinary_animation_RotationAnimation.RotationAnimation, "paintXY").length > 0) alias paintXY = org_allbinary_animation_RotationAnimation.RotationAnimation.paintXY;
    static if (__traits(hasMember, org_allbinary_animation_RotationAnimation.RotationAnimation, "getBasicColorP") && __traits(getOverloads, org_allbinary_animation_RotationAnimation.RotationAnimation, "getBasicColorP").length > 0) alias getBasicColorP = org_allbinary_animation_RotationAnimation.RotationAnimation.getBasicColorP;
    static if (__traits(hasMember, org_allbinary_animation_RotationAnimation.RotationAnimation, "setBasicColorP") && __traits(getOverloads, org_allbinary_animation_RotationAnimation.RotationAnimation, "setBasicColorP").length > 0) alias setBasicColorP = org_allbinary_animation_RotationAnimation.RotationAnimation.setBasicColorP;
    

    this(AngleInfo angleInfo, int[][][] currentPoints, BasicColor basicColor, AnimationBehavior animationBehavior)
    {
        super(angleInfo, CircularIndexUtil.createInstance(360 / cast(int) (angleInfo.getAngleIncrementInfo().getAngleIncrement())), animationBehavior);
        this.jfields_VectorBaseRotationAnimation();
        this.setPoints(currentPoints);
        this.setBasicColorP(basicColor);
    }
    

    override int getAnimationSize()
    {
        return this.getSize();
    }
    

    override int getFrame()
    {
        return this.circularIndexUtil.getIndex();
    }
    

    override void setFrame(int index)
    {
        this.circularIndexUtil.setIndex(index);
    }
    

    override void nextFrame()
    {
        this.circularIndexUtil.next();
    }
    

    override void previousFrame()
    {
        this.circularIndexUtil.previous();
    }
    

    override int getSize()
    {
        return cast(int) this.currentPoints.length;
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
        this.basicSetColorUtil.setBasicColorP(graphics, this.basicColor);
        try {
            int nextPointX = 0;
            int nextPointY = 0;
            int[] nextPoint;
            int[] point;
            int[][] currentPointsFrame = this.currentPoints[this.circularIndexUtil.getIndex()];
            int size = cast(int) currentPointsFrame.length;
            int index = size - 2;
            while (--index >= 0) {
                nextPoint = currentPointsFrame[index];
                point = currentPointsFrame[index + 1];
                nextPointX = nextPoint[0];
                nextPointY = nextPoint[1];
                if (nextPointX != 1000) {
                    graphics.drawLine(point[0] + x, point[1] + y, nextPointX + x, nextPointY + y);
                } else {
                    index--;
                }
            }
        } catch (JException e) {
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "paintVectors", e);
        }
    }
    

    int[][] getPoints(int frame)
    {
        return this.currentPoints[frame];
    }
    

    void setPoints(int[][][] currentPoints)
    {
        this.currentPoints = currentPoints;
        this.circularIndexUtil = CircularIndexUtil.createInstance(cast(int) this.currentPoints.length);
    }
    

    override BasicColor getBasicColorP()
    {
        return super.getBasicColorP();
    }
    

    override void setBasicColorP(BasicColor basicColor)
    {
        super.setBasicColorP(basicColor);
    }
}

