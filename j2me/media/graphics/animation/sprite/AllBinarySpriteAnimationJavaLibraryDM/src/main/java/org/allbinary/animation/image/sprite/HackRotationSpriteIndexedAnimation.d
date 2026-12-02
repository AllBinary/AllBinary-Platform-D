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
module org_allbinary_animation_image_sprite_HackRotationSpriteIndexedAnimation;

import jall;
static import javax_microedition_lcdui_Graphics;
static import javax_microedition_lcdui_Image;
static import javax_microedition_lcdui_game_Sprite;
static import org_allbinary_animation_AnimationBehavior;
static import org_allbinary_animation_RotationAnimation;
static import org_allbinary_logic_math_PrimitiveIntUtil;
static import org_allbinary_math_AngleInfo;
static import org_allbinary_util_CircularIndexUtil;

class HackRotationSpriteIndexedAnimation : org_allbinary_animation_RotationAnimation.RotationAnimation
{
    alias Graphics = javax_microedition_lcdui_Graphics.Graphics;
    alias Image = javax_microedition_lcdui_Image.Image;
    alias Sprite = javax_microedition_lcdui_game_Sprite.Sprite;
    alias AnimationBehavior = org_allbinary_animation_AnimationBehavior.AnimationBehavior;
    alias RotationAnimation = org_allbinary_animation_RotationAnimation.RotationAnimation;
    alias PrimitiveIntUtil = org_allbinary_logic_math_PrimitiveIntUtil.PrimitiveIntUtil;
    alias AngleInfo = org_allbinary_math_AngleInfo.AngleInfo;
    alias CircularIndexUtil = org_allbinary_util_CircularIndexUtil.CircularIndexUtil;
    Sprite sprite;
    private Image image;
    static if (__traits(hasMember, org_allbinary_animation_RotationAnimation.RotationAnimation, "getAnimationSize") && __traits(getOverloads, org_allbinary_animation_RotationAnimation.RotationAnimation, "getAnimationSize").length > 0) alias getAnimationSize = org_allbinary_animation_RotationAnimation.RotationAnimation.getAnimationSize;
    static if (__traits(hasMember, org_allbinary_animation_RotationAnimation.RotationAnimation, "paintXY") && __traits(getOverloads, org_allbinary_animation_RotationAnimation.RotationAnimation, "paintXY").length > 0) alias paintXY = org_allbinary_animation_RotationAnimation.RotationAnimation.paintXY;
    static if (__traits(hasMember, org_allbinary_animation_RotationAnimation.RotationAnimation, "nextRotation") && __traits(getOverloads, org_allbinary_animation_RotationAnimation.RotationAnimation, "nextRotation").length > 0) alias nextRotation = org_allbinary_animation_RotationAnimation.RotationAnimation.nextRotation;
    static if (__traits(hasMember, org_allbinary_animation_RotationAnimation.RotationAnimation, "previousRotation") && __traits(getOverloads, org_allbinary_animation_RotationAnimation.RotationAnimation, "previousRotation").length > 0) alias previousRotation = org_allbinary_animation_RotationAnimation.RotationAnimation.previousRotation;
    static if (__traits(hasMember, org_allbinary_animation_RotationAnimation.RotationAnimation, "getSize") && __traits(getOverloads, org_allbinary_animation_RotationAnimation.RotationAnimation, "getSize").length > 0) alias getSize = org_allbinary_animation_RotationAnimation.RotationAnimation.getSize;
    static if (__traits(hasMember, org_allbinary_animation_RotationAnimation.RotationAnimation, "setFrame") && __traits(getOverloads, org_allbinary_animation_RotationAnimation.RotationAnimation, "setFrame").length > 0) alias setFrame = org_allbinary_animation_RotationAnimation.RotationAnimation.setFrame;
    static if (__traits(hasMember, org_allbinary_animation_RotationAnimation.RotationAnimation, "getFrame") && __traits(getOverloads, org_allbinary_animation_RotationAnimation.RotationAnimation, "getFrame").length > 0) alias getFrame = org_allbinary_animation_RotationAnimation.RotationAnimation.getFrame;
    static if (__traits(hasMember, org_allbinary_animation_RotationAnimation.RotationAnimation, "setSequence") && __traits(getOverloads, org_allbinary_animation_RotationAnimation.RotationAnimation, "setSequence").length > 0) alias setSequence = org_allbinary_animation_RotationAnimation.RotationAnimation.setSequence;
    static if (__traits(hasMember, org_allbinary_animation_RotationAnimation.RotationAnimation, "getSequence") && __traits(getOverloads, org_allbinary_animation_RotationAnimation.RotationAnimation, "getSequence").length > 0) alias getSequence = org_allbinary_animation_RotationAnimation.RotationAnimation.getSequence;
    

    this(Sprite sprite, Image image, AngleInfo angleInfo, AnimationBehavior animationBehavior)
    {
        super(angleInfo, CircularIndexUtil.createInstance(360 / cast(int) (angleInfo.getAngleIncrementInfo().getAngleIncrement())), animationBehavior);
        this.sprite = sprite;
        this.image = image;
    }
    

    override int getAnimationSize()
    {
        return this.getSize();
    }
    

    void paintFrame(Graphics g, int frame, int x, int y)
    {
        this.setFrame(frame);
        this.paintXY(g, x, y);
    }
    

    override void paintXY(Graphics g, int x, int y)
    {
        this.sprite.setPosition(x, y);
        this.paint(g);
    }
    

    void paint(Graphics g)
    {
        this.sprite.paint(g);
    }
    

    override void nextRotation()
    {
        this.sprite.nextFrame();
    }
    

    override void previousRotation()
    {
        this.sprite.prevFrame();
    }
    

    override int getSize()
    {
        return this.sprite.getRawFrameCount();
    }
    

    override void setFrame(int frame)
    {
        this.sprite.setFrame(frame);
    }
    

    override int getFrame()
    {
        return this.sprite.getFrame();
    }
    

    override void setSequence(int[] sequence)
    {
    }
    

    override int[] getSequence()
    {
        return PrimitiveIntUtil.getArrayInstance();
    }
}

