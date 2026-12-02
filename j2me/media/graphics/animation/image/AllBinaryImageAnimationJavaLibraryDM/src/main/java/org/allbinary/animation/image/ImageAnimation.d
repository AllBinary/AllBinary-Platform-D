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
module org_allbinary_animation_image_ImageAnimation;

import jall;
static import javax_microedition_lcdui_Graphics;
static import javax_microedition_lcdui_Image;
static import org_allbinary_DisposalUtil;
static import org_allbinary_animation_AnimationBehavior;
static import org_allbinary_animation_IndexedAnimation;
static import org_allbinary_graphics_Anchor;
static import org_allbinary_logic_math_PrimitiveIntUtil;

class ImageAnimation : org_allbinary_animation_IndexedAnimation.IndexedAnimation
{
    alias Graphics = javax_microedition_lcdui_Graphics.Graphics;
    alias Image = javax_microedition_lcdui_Image.Image;
    alias DisposalUtil = org_allbinary_DisposalUtil.DisposalUtil;
    alias AnimationBehavior = org_allbinary_animation_AnimationBehavior.AnimationBehavior;
    alias IndexedAnimation = org_allbinary_animation_IndexedAnimation.IndexedAnimation;
    alias Anchor = org_allbinary_graphics_Anchor.Anchor;
    alias PrimitiveIntUtil = org_allbinary_logic_math_PrimitiveIntUtil.PrimitiveIntUtil;
    private Image image;
    private int anchor;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_ImageAnimation()
{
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
    

    this(Image image, AnimationBehavior animationBehavior)
    {
        super(animationBehavior);
        this.jfields_ImageAnimation();
        this.image = image;
    }
    

    override int getAnimationSize()
    {
        return this.getSize();
    }
    

    override void nextFrame()
    {
    }
    

    override void previousFrame()
    {
    }
    

    override void setFrame(int index)
    {
    }
    

    override int getFrame()
    {
        return 0;
    }
    

    override int getSize()
    {
        return 1;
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
        graphics.drawImage(this.image, x, y, this.anchor);
    }
    

    Image getImage()
    {
        return this.image;
    }
    

    void close()
    {
        DisposalUtil.getInstance().disposeImage(this.image);
    }
    

    void finalize()
    {
        DisposalUtil.getInstance().disposeImage(this.image);
    }
}

