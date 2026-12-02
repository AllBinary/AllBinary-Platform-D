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
module org_allbinary_animation_image_BottomToTopImageAnimation;

import jall;
static import javax_microedition_lcdui_Graphics;
static import javax_microedition_lcdui_Image;
static import javax_microedition_lcdui_game_Sprite;
static import org_allbinary_animation_AnimationBehavior;
static import org_allbinary_graphics_Anchor;
static import org_allbinary_logic_math_PrimitiveIntUtil;
static import org_allbinary_animation_image_ImageSegmentAnimation;

class BottomToTopImageAnimation : org_allbinary_animation_image_ImageSegmentAnimation.ImageSegmentAnimation
{
    alias Graphics = javax_microedition_lcdui_Graphics.Graphics;
    alias Image = javax_microedition_lcdui_Image.Image;
    alias Sprite = javax_microedition_lcdui_game_Sprite.Sprite;
    alias AnimationBehavior = org_allbinary_animation_AnimationBehavior.AnimationBehavior;
    alias Anchor = org_allbinary_graphics_Anchor.Anchor;
    alias PrimitiveIntUtil = org_allbinary_logic_math_PrimitiveIntUtil.PrimitiveIntUtil;
    alias ImageSegmentAnimation = org_allbinary_animation_image_ImageSegmentAnimation.ImageSegmentAnimation;
    private int startHeight;
    private int currentHeight;
    private int anchor;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_BottomToTopImageAnimation()
{
    this.anchor = Anchor.TOP_LEFT;
}
    static if (__traits(hasMember, org_allbinary_animation_image_ImageSegmentAnimation.ImageSegmentAnimation, "nextFrame") && __traits(getOverloads, org_allbinary_animation_image_ImageSegmentAnimation.ImageSegmentAnimation, "nextFrame").length > 0) alias nextFrame = org_allbinary_animation_image_ImageSegmentAnimation.ImageSegmentAnimation.nextFrame;
    static if (__traits(hasMember, org_allbinary_animation_image_ImageSegmentAnimation.ImageSegmentAnimation, "previousFrame") && __traits(getOverloads, org_allbinary_animation_image_ImageSegmentAnimation.ImageSegmentAnimation, "previousFrame").length > 0) alias previousFrame = org_allbinary_animation_image_ImageSegmentAnimation.ImageSegmentAnimation.previousFrame;
    static if (__traits(hasMember, org_allbinary_animation_image_ImageSegmentAnimation.ImageSegmentAnimation, "setFrame") && __traits(getOverloads, org_allbinary_animation_image_ImageSegmentAnimation.ImageSegmentAnimation, "setFrame").length > 0) alias setFrame = org_allbinary_animation_image_ImageSegmentAnimation.ImageSegmentAnimation.setFrame;
    static if (__traits(hasMember, org_allbinary_animation_image_ImageSegmentAnimation.ImageSegmentAnimation, "paintXY") && __traits(getOverloads, org_allbinary_animation_image_ImageSegmentAnimation.ImageSegmentAnimation, "paintXY").length > 0) alias paintXY = org_allbinary_animation_image_ImageSegmentAnimation.ImageSegmentAnimation.paintXY;
    

    this(Image image, AnimationBehavior animationBehavior)
    {
        super(image, PrimitiveIntUtil.getArrayInstance(), animationBehavior);
        this.jfields_BottomToTopImageAnimation();
        this.setFrame(this.getSize() - 1);
    }
    

    override void nextFrame()
    {
        super.previousFrame();
        this.update();
    }
    

    override void previousFrame()
    {
        super.nextFrame();
        this.update();
    }
    

    override void setFrame(int index)
    {
        super.setFrame(index);
        this.update();
    }
    

    private void update()
    {
        this.startHeight = this.getDrawHeight() * this.getFrame() / this.getSize();
        this.currentHeight = this.getDrawHeight() - this.startHeight;
    }
    

    override void paintXY(Graphics graphics, int x, int y)
    {
        graphics.drawRegion(this.getImage(), this.getStartX(), this.startHeight, this.getDrawWidth(), this.currentHeight, Sprite.TRANS_NONE, x, y + this.startHeight, this.anchor);
    }
}

