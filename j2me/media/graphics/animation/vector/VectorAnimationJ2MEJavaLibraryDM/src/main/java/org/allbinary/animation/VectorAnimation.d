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
module org_allbinary_animation_VectorAnimation;

import jall;
static import javax_microedition_lcdui_Graphics;
static import org_allbinary_graphics_color_BasicColor;
static import org_allbinary_logic_NullUtil;
static import org_allbinary_logic_math_PrimitiveIntUtil;
static import org_allbinary_util_CircularIndexUtil;
static import org_allbinary_animation_IndexedAnimation;
static import org_allbinary_animation_VectorAnimationInterface;
static import org_allbinary_animation_AnimationBehavior;

class VectorAnimation : org_allbinary_animation_IndexedAnimation.IndexedAnimation, org_allbinary_animation_VectorAnimationInterface.VectorAnimationInterface
{
    alias Graphics = javax_microedition_lcdui_Graphics.Graphics;
    alias BasicColor = org_allbinary_graphics_color_BasicColor.BasicColor;
    alias NullUtil = org_allbinary_logic_NullUtil.NullUtil;
    alias PrimitiveIntUtil = org_allbinary_logic_math_PrimitiveIntUtil.PrimitiveIntUtil;
    alias CircularIndexUtil = org_allbinary_util_CircularIndexUtil.CircularIndexUtil;
    alias IndexedAnimation = org_allbinary_animation_IndexedAnimation.IndexedAnimation;
    alias VectorAnimationInterface = org_allbinary_animation_VectorAnimationInterface.VectorAnimationInterface;
    alias AnimationBehavior = org_allbinary_animation_AnimationBehavior.AnimationBehavior;
    private int[][][] currentPoints;
    private CircularIndexUtil circularIndexUtil;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_VectorAnimation()
{
    this.currentPoints = NullUtil.getInstance().NULL_INT_ARRAY_ARRAY_ARRAY;
    this.circularIndexUtil = CircularIndexUtil.createInstance(0);
}
    static if (__traits(hasMember, org_allbinary_animation_IndexedAnimation.IndexedAnimation, "setBasicColorP")) alias setBasicColorP = org_allbinary_animation_IndexedAnimation.IndexedAnimation.setBasicColorP;
    static if (__traits(hasMember, org_allbinary_animation_IndexedAnimation.IndexedAnimation, "changeBasicColor")) alias changeBasicColor = org_allbinary_animation_IndexedAnimation.IndexedAnimation.changeBasicColor;
    static if (__traits(hasMember, org_allbinary_animation_IndexedAnimation.IndexedAnimation, "setAlpha")) alias setAlpha = org_allbinary_animation_IndexedAnimation.IndexedAnimation.setAlpha;
    static if (__traits(hasMember, org_allbinary_animation_IndexedAnimation.IndexedAnimation, "setScale")) alias setScale = org_allbinary_animation_IndexedAnimation.IndexedAnimation.setScale;
    static if (__traits(hasMember, org_allbinary_animation_IndexedAnimation.IndexedAnimation, "setMaxScale")) alias setMaxScale = org_allbinary_animation_IndexedAnimation.IndexedAnimation.setMaxScale;
    static if (__traits(hasMember, org_allbinary_animation_IndexedAnimation.IndexedAnimation, "getAnimationSize")) alias getAnimationSize = org_allbinary_animation_IndexedAnimation.IndexedAnimation.getAnimationSize;
    static if (__traits(hasMember, org_allbinary_animation_IndexedAnimation.IndexedAnimation, "getSize")) alias getSize = org_allbinary_animation_IndexedAnimation.IndexedAnimation.getSize;
    static if (__traits(hasMember, org_allbinary_animation_IndexedAnimation.IndexedAnimation, "setSequence")) alias setSequence = org_allbinary_animation_IndexedAnimation.IndexedAnimation.setSequence;
    static if (__traits(hasMember, org_allbinary_animation_IndexedAnimation.IndexedAnimation, "getSequence")) alias getSequence = org_allbinary_animation_IndexedAnimation.IndexedAnimation.getSequence;
    static if (__traits(hasMember, org_allbinary_animation_IndexedAnimation.IndexedAnimation, "nextFrame")) alias nextFrame = org_allbinary_animation_IndexedAnimation.IndexedAnimation.nextFrame;
    static if (__traits(hasMember, org_allbinary_animation_IndexedAnimation.IndexedAnimation, "previousFrame")) alias previousFrame = org_allbinary_animation_IndexedAnimation.IndexedAnimation.previousFrame;
    static if (__traits(hasMember, org_allbinary_animation_IndexedAnimation.IndexedAnimation, "paintXY")) alias paintXY = org_allbinary_animation_IndexedAnimation.IndexedAnimation.paintXY;
    static if (__traits(hasMember, org_allbinary_animation_IndexedAnimation.IndexedAnimation, "getFrame")) alias getFrame = org_allbinary_animation_IndexedAnimation.IndexedAnimation.getFrame;
    static if (__traits(hasMember, org_allbinary_animation_IndexedAnimation.IndexedAnimation, "setFrame")) alias setFrame = org_allbinary_animation_IndexedAnimation.IndexedAnimation.setFrame;
    static if (__traits(hasMember, org_allbinary_animation_IndexedAnimation.IndexedAnimation, "getBasicColorP")) alias getBasicColorP = org_allbinary_animation_IndexedAnimation.IndexedAnimation.getBasicColorP;
    

    static VectorAnimation createVectorAnimation(int[][] currentPoints2, BasicColor basicColor, AnimationBehavior animationBehavior)
    {
        int[][][] currentPoints = new int[][][](1, cast(int) currentPoints2.length, 2);
        int size = cast(int) currentPoints2.length;
        for (int index = 0; index < size; index++) {
            currentPoints[0][index][0] = currentPoints2[index][0];
            currentPoints[0][index][1] = currentPoints2[index][1];
        }
        return new VectorAnimation(currentPoints, basicColor, animationBehavior);
    }
    

    this(int[][][] currentPoints, BasicColor basicColor, AnimationBehavior animationBehavior)
    {
        super(animationBehavior);
        this.jfields_VectorAnimation();
        this.setPoints(currentPoints);
        this.setBasicColorP(basicColor);
    }
    

    override void setBasicColorP(BasicColor basicColor)
    {
        bool changed = false;
        if (this.getBasicColorP() is null || this.getBasicColorP().intValue() != basicColor.intValue()) {
            changed = true;
        }
        super.setBasicColorP(basicColor);
        if (changed) {
            this.updateModifiers();
        }
    }
    

    override void changeBasicColor(BasicColor basicColor)
    {
        bool changed = false;
        if (this.getChangeBasicColor() is null || this.getChangeBasicColor().intValue() != basicColor.intValue()) {
            changed = true;
        }
        super.changeBasicColor(basicColor);
        if (changed) {
            this.updateModifiers();
        }
    }
    

    override void setAlpha(int alpha)
    {
        bool changed = false;
        if (this.alphaP != alpha) {
            changed = true;
        }
        super.setAlpha(alpha);
        if (changed) {
            this.updateModifiers();
        }
    }
    

    override void setScale(float scaleX, float scaleY)
    {
    }
    

    override void setMaxScale(float maxScaleX, float maxScaleY)
    {
    }
    

    private void updateModifiers()
    {
    }
    

    override int getAnimationSize()
    {
        return this.getSize();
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
    

    override void nextFrame()
    {
        this.circularIndexUtil.next();
    }
    

    override void previousFrame()
    {
        this.circularIndexUtil.previous();
    }
    

    void paintVectors(Graphics graphics, int x, int y)
    {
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
    

    override void paintXY(Graphics graphics, int x, int y)
    {
        this.basicSetColorUtil.setBasicColorP(graphics, this.basicColor);
        this.paintVectors(graphics, x, y);
    }
    

    override int getFrame()
    {
        return this.circularIndexUtil.getIndex();
    }
    

    override void setFrame(int index)
    {
        this.circularIndexUtil.setIndex(index);
    }
    

    int[][] getPoints(int frame)
    {
        return this.currentPoints[frame];
    }
    

    void setPoints(int[][][] currentPoints)
    {
        this.currentPoints = currentPoints;
        this.circularIndexUtil = CircularIndexUtil.createInstance(cast(int) currentPoints.length);
    }
    

    override BasicColor getBasicColorP()
    {
        return super.getBasicColorP();
    }
}

