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
module org_allbinary_animation_image_ImageSegmentAnimation;

import jall;
static import javax_microedition_lcdui_Graphics;
static import javax_microedition_lcdui_Image;
static import org_allbinary_animation_AnimationBehavior;
static import org_allbinary_util_CircularIndexUtil;
static import org_allbinary_animation_image_ImageAnimation;

class ImageSegmentAnimation : org_allbinary_animation_image_ImageAnimation.ImageAnimation
{
    alias Graphics = javax_microedition_lcdui_Graphics.Graphics;
    alias Image = javax_microedition_lcdui_Image.Image;
    alias AnimationBehavior = org_allbinary_animation_AnimationBehavior.AnimationBehavior;
    alias CircularIndexUtil = org_allbinary_util_CircularIndexUtil.CircularIndexUtil;
    alias ImageAnimation = org_allbinary_animation_image_ImageAnimation.ImageAnimation;
    private int startX;
    private int startY;
    private int drawWidth;
    private int drawHeight;
    private CircularIndexUtil circularIndexUtil;
    private int[] sequenceArray;
    static if (__traits(hasMember, org_allbinary_animation_image_ImageAnimation.ImageAnimation, "nextFrame") && __traits(getOverloads, org_allbinary_animation_image_ImageAnimation.ImageAnimation, "nextFrame").length > 0) alias nextFrame = org_allbinary_animation_image_ImageAnimation.ImageAnimation.nextFrame;
    static if (__traits(hasMember, org_allbinary_animation_image_ImageAnimation.ImageAnimation, "previousFrame") && __traits(getOverloads, org_allbinary_animation_image_ImageAnimation.ImageAnimation, "previousFrame").length > 0) alias previousFrame = org_allbinary_animation_image_ImageAnimation.ImageAnimation.previousFrame;
    static if (__traits(hasMember, org_allbinary_animation_image_ImageAnimation.ImageAnimation, "setFrame") && __traits(getOverloads, org_allbinary_animation_image_ImageAnimation.ImageAnimation, "setFrame").length > 0) alias setFrame = org_allbinary_animation_image_ImageAnimation.ImageAnimation.setFrame;
    static if (__traits(hasMember, org_allbinary_animation_image_ImageAnimation.ImageAnimation, "getFrame") && __traits(getOverloads, org_allbinary_animation_image_ImageAnimation.ImageAnimation, "getFrame").length > 0) alias getFrame = org_allbinary_animation_image_ImageAnimation.ImageAnimation.getFrame;
    static if (__traits(hasMember, org_allbinary_animation_image_ImageAnimation.ImageAnimation, "getSize") && __traits(getOverloads, org_allbinary_animation_image_ImageAnimation.ImageAnimation, "getSize").length > 0) alias getSize = org_allbinary_animation_image_ImageAnimation.ImageAnimation.getSize;
    static if (__traits(hasMember, org_allbinary_animation_image_ImageAnimation.ImageAnimation, "setSequence") && __traits(getOverloads, org_allbinary_animation_image_ImageAnimation.ImageAnimation, "setSequence").length > 0) alias setSequence = org_allbinary_animation_image_ImageAnimation.ImageAnimation.setSequence;
    static if (__traits(hasMember, org_allbinary_animation_image_ImageAnimation.ImageAnimation, "getSequence") && __traits(getOverloads, org_allbinary_animation_image_ImageAnimation.ImageAnimation, "getSequence").length > 0) alias getSequence = org_allbinary_animation_image_ImageAnimation.ImageAnimation.getSequence;
    static if (__traits(hasMember, org_allbinary_animation_image_ImageAnimation.ImageAnimation, "paintXY") && __traits(getOverloads, org_allbinary_animation_image_ImageAnimation.ImageAnimation, "paintXY").length > 0) alias paintXY = org_allbinary_animation_image_ImageAnimation.ImageAnimation.paintXY;
    

    this(Image image, int[] sequenceArray, AnimationBehavior animationBehavior)
    {
        super(image, animationBehavior);
        this.startX = 0;
        this.startY = 0;
        this.drawWidth = this.getImage().getWidth();
        this.drawHeight = this.getImage().getHeight();
        this.circularIndexUtil = CircularIndexUtil.createInstance(this.drawHeight);
        this.sequenceArray = sequenceArray;
    }
    

    override void nextFrame()
    {
        this.circularIndexUtil.next();
    }
    

    override void previousFrame()
    {
        this.circularIndexUtil.previous();
    }
    

    override void setFrame(int index)
    {
        this.circularIndexUtil.setIndex(index);
    }
    

    override int getFrame()
    {
        return this.circularIndexUtil.getIndex();
    }
    

    override int getSize()
    {
        return this.circularIndexUtil.getSize();
    }
    

    override void setSequence(int[] sequenceArray)
    {
        this.sequenceArray = sequenceArray;
    }
    

    override int[] getSequence()
    {
        return this.sequenceArray;
    }
    

    override void paintXY(Graphics graphics, int x, int y)
    {
    }
    

    int getStartX()
    {
        return this.startX;
    }
    

    void setStartX(int startX)
    {
        this.startX = startX;
    }
    

    int getStartY()
    {
        return this.startY;
    }
    

    void setStartY(int startY)
    {
        this.startY = startY;
    }
    

    int getDrawWidth()
    {
        return this.drawWidth;
    }
    

    void setDrawWidth(int drawWidth)
    {
        this.drawWidth = drawWidth;
    }
    

    int getDrawHeight()
    {
        return this.drawHeight;
    }
    

    void setDrawHeight(int drawHeight)
    {
        this.drawHeight = drawHeight;
    }
}

