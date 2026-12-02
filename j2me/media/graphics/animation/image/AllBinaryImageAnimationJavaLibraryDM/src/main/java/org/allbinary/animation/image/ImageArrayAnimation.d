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
module org_allbinary_animation_image_ImageArrayAnimation;

import jall;
static import javax_microedition_lcdui_Graphics;
static import javax_microedition_lcdui_Image;
static import javax_microedition_lcdui_NullImage;
static import org_allbinary_animation_AnimationBehavior;
static import org_allbinary_animation_IndexedAnimation;
static import org_allbinary_graphics_Anchor;
static import org_allbinary_logic_math_PrimitiveIntUtil;
static import org_allbinary_util_CircularIndexUtil;

class ImageArrayAnimation : org_allbinary_animation_IndexedAnimation.IndexedAnimation
{
    alias Graphics = javax_microedition_lcdui_Graphics.Graphics;
    alias Image = javax_microedition_lcdui_Image.Image;
    alias NullImage = javax_microedition_lcdui_NullImage.NullImage;
    alias AnimationBehavior = org_allbinary_animation_AnimationBehavior.AnimationBehavior;
    alias IndexedAnimation = org_allbinary_animation_IndexedAnimation.IndexedAnimation;
    alias Anchor = org_allbinary_graphics_Anchor.Anchor;
    alias PrimitiveIntUtil = org_allbinary_logic_math_PrimitiveIntUtil.PrimitiveIntUtil;
    alias CircularIndexUtil = org_allbinary_util_CircularIndexUtil.CircularIndexUtil;
    private Image[] imageArray;
    private int totalFrames;
    CircularIndexUtil circularIndexUtil;
    private int anchor;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_ImageArrayAnimation()
{
    this.imageArray = NullImage.NULL_IMAGE_ARRAY;
    this.circularIndexUtil = CircularIndexUtil.NULL_CIRCULAR_INDEX_UTIL;
    this.anchor = Anchor.TOP_LEFT;
}
    static if (__traits(hasMember, org_allbinary_animation_IndexedAnimation.IndexedAnimation, "getAnimationSize") && __traits(getOverloads, org_allbinary_animation_IndexedAnimation.IndexedAnimation, "getAnimationSize").length > 0) alias getAnimationSize = org_allbinary_animation_IndexedAnimation.IndexedAnimation.getAnimationSize;
    static if (__traits(hasMember, org_allbinary_animation_IndexedAnimation.IndexedAnimation, "nextFrame") && __traits(getOverloads, org_allbinary_animation_IndexedAnimation.IndexedAnimation, "nextFrame").length > 0) alias nextFrame = org_allbinary_animation_IndexedAnimation.IndexedAnimation.nextFrame;
    static if (__traits(hasMember, org_allbinary_animation_IndexedAnimation.IndexedAnimation, "previousFrame") && __traits(getOverloads, org_allbinary_animation_IndexedAnimation.IndexedAnimation, "previousFrame").length > 0) alias previousFrame = org_allbinary_animation_IndexedAnimation.IndexedAnimation.previousFrame;
    static if (__traits(hasMember, org_allbinary_animation_IndexedAnimation.IndexedAnimation, "setFrame") && __traits(getOverloads, org_allbinary_animation_IndexedAnimation.IndexedAnimation, "setFrame").length > 0) alias setFrame = org_allbinary_animation_IndexedAnimation.IndexedAnimation.setFrame;
    static if (__traits(hasMember, org_allbinary_animation_IndexedAnimation.IndexedAnimation, "getFrame") && __traits(getOverloads, org_allbinary_animation_IndexedAnimation.IndexedAnimation, "getFrame").length > 0) alias getFrame = org_allbinary_animation_IndexedAnimation.IndexedAnimation.getFrame;
    static if (__traits(hasMember, org_allbinary_animation_IndexedAnimation.IndexedAnimation, "getSize") && __traits(getOverloads, org_allbinary_animation_IndexedAnimation.IndexedAnimation, "getSize").length > 0) alias getSize = org_allbinary_animation_IndexedAnimation.IndexedAnimation.getSize;
    static if (__traits(hasMember, org_allbinary_animation_IndexedAnimation.IndexedAnimation, "setSequence") && __traits(getOverloads, org_allbinary_animation_IndexedAnimation.IndexedAnimation, "setSequence").length > 0) alias setSequence = org_allbinary_animation_IndexedAnimation.IndexedAnimation.setSequence;
    static if (__traits(hasMember, org_allbinary_animation_IndexedAnimation.IndexedAnimation, "getSequence") && __traits(getOverloads, org_allbinary_animation_IndexedAnimation.IndexedAnimation, "getSequence").length > 0) alias getSequence = org_allbinary_animation_IndexedAnimation.IndexedAnimation.getSequence;
    static if (__traits(hasMember, org_allbinary_animation_IndexedAnimation.IndexedAnimation, "paintXY") && __traits(getOverloads, org_allbinary_animation_IndexedAnimation.IndexedAnimation, "paintXY").length > 0) alias paintXY = org_allbinary_animation_IndexedAnimation.IndexedAnimation.paintXY;
    

    this(Image[] imageArray, AnimationBehavior animationBehavior)
    {
        super(animationBehavior);
        this.jfields_ImageArrayAnimation();
        this.setImageArray(imageArray);
    }
    

    override int getAnimationSize()
    {
        return this.getSize();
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
        return this.totalFrames;
    }
    

    override void setSequence(int[] sequence)
    {
    }
    

    override int[] getSequence()
    {
        return PrimitiveIntUtil.getArrayInstance();
    }
    

    Image getImage(int index)
    {
        return this.imageArray[index];
    }
    

    Image[] getImageArray()
    {
        return this.imageArray;
    }
    

    void setImageArray(Image[] imageArray)
    {
        this.imageArray = imageArray;
        this.totalFrames = cast(int) imageArray.length;
        this.circularIndexUtil = CircularIndexUtil.createInstance(this.totalFrames);
    }
    

    override void paintXY(Graphics graphics, int x, int y)
    {
        graphics.drawImage(this.imageArray[this.circularIndexUtil.getIndex()], x, y, this.anchor);
    }
}

