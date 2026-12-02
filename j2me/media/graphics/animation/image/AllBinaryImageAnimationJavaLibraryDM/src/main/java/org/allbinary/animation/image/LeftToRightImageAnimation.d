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
module org_allbinary_animation_image_LeftToRightImageAnimation;

import jall;
static import javax_microedition_lcdui_Graphics;
static import javax_microedition_lcdui_Image;
static import javax_microedition_lcdui_game_Sprite;
static import org_allbinary_animation_AnimationBehavior;
static import org_allbinary_graphics_Anchor;
static import org_allbinary_animation_image_ImageSegmentAnimation;

class LeftToRightImageAnimation : org_allbinary_animation_image_ImageSegmentAnimation.ImageSegmentAnimation
{
    alias Graphics = javax_microedition_lcdui_Graphics.Graphics;
    alias Image = javax_microedition_lcdui_Image.Image;
    alias Sprite = javax_microedition_lcdui_game_Sprite.Sprite;
    alias AnimationBehavior = org_allbinary_animation_AnimationBehavior.AnimationBehavior;
    alias Anchor = org_allbinary_graphics_Anchor.Anchor;
    alias ImageSegmentAnimation = org_allbinary_animation_image_ImageSegmentAnimation.ImageSegmentAnimation;
    private int currentWidth;
    private int anchor;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_LeftToRightImageAnimation()
{
    this.anchor = Anchor.TOP_LEFT;
}
    static if (__traits(hasMember, org_allbinary_animation_image_ImageSegmentAnimation.ImageSegmentAnimation, "nextFrame") && __traits(getOverloads, org_allbinary_animation_image_ImageSegmentAnimation.ImageSegmentAnimation, "nextFrame").length > 0) alias nextFrame = org_allbinary_animation_image_ImageSegmentAnimation.ImageSegmentAnimation.nextFrame;
    static if (__traits(hasMember, org_allbinary_animation_image_ImageSegmentAnimation.ImageSegmentAnimation, "previousFrame") && __traits(getOverloads, org_allbinary_animation_image_ImageSegmentAnimation.ImageSegmentAnimation, "previousFrame").length > 0) alias previousFrame = org_allbinary_animation_image_ImageSegmentAnimation.ImageSegmentAnimation.previousFrame;
    static if (__traits(hasMember, org_allbinary_animation_image_ImageSegmentAnimation.ImageSegmentAnimation, "setFrame") && __traits(getOverloads, org_allbinary_animation_image_ImageSegmentAnimation.ImageSegmentAnimation, "setFrame").length > 0) alias setFrame = org_allbinary_animation_image_ImageSegmentAnimation.ImageSegmentAnimation.setFrame;
    static if (__traits(hasMember, org_allbinary_animation_image_ImageSegmentAnimation.ImageSegmentAnimation, "paintXY") && __traits(getOverloads, org_allbinary_animation_image_ImageSegmentAnimation.ImageSegmentAnimation, "paintXY").length > 0) alias paintXY = org_allbinary_animation_image_ImageSegmentAnimation.ImageSegmentAnimation.paintXY;
    

    this(Image image, int[] sequenceArray, AnimationBehavior animationBehavior)
    {
        super(image, sequenceArray, animationBehavior);
        this.jfields_LeftToRightImageAnimation();
        this.currentWidth = 0;
        if (this.getSequence()[0] == -1) {
            this.setFrame(this.getSize() - 1);
        }
    }
    

    override void nextFrame()
    {
        if (this.getSequence()[0] == -1) {
            super.previousFrame();
        } else {
            super.nextFrame();
        }
        this.update();
    }
    

    override void previousFrame()
    {
        if (this.getSequence()[0] == -1) {
            super.nextFrame();
        } else {
            super.previousFrame();
        }
        this.update();
    }
    

    override void setFrame(int index)
    {
        super.setFrame(index);
        this.update();
    }
    

    private void update()
    {
        this.currentWidth = this.getDrawWidth() * this.getFrame() / this.getSize();
    }
    

    override void paintXY(Graphics graphics, int x, int y)
    {
        graphics.drawRegion(this.getImage(), this.getStartX(), this.getStartY(), this.currentWidth, this.getDrawHeight(), Sprite.TRANS_NONE, x, y, this.anchor);
    }
}

