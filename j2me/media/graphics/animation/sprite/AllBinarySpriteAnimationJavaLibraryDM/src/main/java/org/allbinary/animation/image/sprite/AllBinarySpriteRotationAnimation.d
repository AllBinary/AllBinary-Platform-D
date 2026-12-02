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
module org_allbinary_animation_image_sprite_AllBinarySpriteRotationAnimation;

import jall;
static import javax_microedition_lcdui_Image;
static import javax_microedition_lcdui_game_Sprite;
static import org_allbinary_animation_AnimationBehavior;
static import org_allbinary_direction_Direction;
static import org_allbinary_math_Angle;
static import org_allbinary_math_AngleFactory;
static import org_allbinary_math_AngleInfo;
static import org_allbinary_animation_image_sprite_HackRotationSpriteIndexedAnimation;

class AllBinarySpriteRotationAnimation : org_allbinary_animation_image_sprite_HackRotationSpriteIndexedAnimation.HackRotationSpriteIndexedAnimation
{
    alias Image = javax_microedition_lcdui_Image.Image;
    alias Sprite = javax_microedition_lcdui_game_Sprite.Sprite;
    alias AnimationBehavior = org_allbinary_animation_AnimationBehavior.AnimationBehavior;
    alias Direction = org_allbinary_direction_Direction.Direction;
    alias Angle = org_allbinary_math_Angle.Angle;
    alias AngleFactory = org_allbinary_math_AngleFactory.AngleFactory;
    alias AngleInfo = org_allbinary_math_AngleInfo.AngleInfo;
    alias HackRotationSpriteIndexedAnimation = org_allbinary_animation_image_sprite_HackRotationSpriteIndexedAnimation.HackRotationSpriteIndexedAnimation;
    static if (__traits(hasMember, org_allbinary_animation_image_sprite_HackRotationSpriteIndexedAnimation.HackRotationSpriteIndexedAnimation, "nextRotation") && __traits(getOverloads, org_allbinary_animation_image_sprite_HackRotationSpriteIndexedAnimation.HackRotationSpriteIndexedAnimation, "nextRotation").length > 0) alias nextRotation = org_allbinary_animation_image_sprite_HackRotationSpriteIndexedAnimation.HackRotationSpriteIndexedAnimation.nextRotation;
    static if (__traits(hasMember, org_allbinary_animation_image_sprite_HackRotationSpriteIndexedAnimation.HackRotationSpriteIndexedAnimation, "previousRotation") && __traits(getOverloads, org_allbinary_animation_image_sprite_HackRotationSpriteIndexedAnimation.HackRotationSpriteIndexedAnimation, "previousRotation").length > 0) alias previousRotation = org_allbinary_animation_image_sprite_HackRotationSpriteIndexedAnimation.HackRotationSpriteIndexedAnimation.previousRotation;
    static if (__traits(hasMember, org_allbinary_animation_image_sprite_HackRotationSpriteIndexedAnimation.HackRotationSpriteIndexedAnimation, "setFrameByDirection") && __traits(getOverloads, org_allbinary_animation_image_sprite_HackRotationSpriteIndexedAnimation.HackRotationSpriteIndexedAnimation, "setFrameByDirection").length > 0) alias setFrameByDirection = org_allbinary_animation_image_sprite_HackRotationSpriteIndexedAnimation.HackRotationSpriteIndexedAnimation.setFrameByDirection;
    static if (__traits(hasMember, org_allbinary_animation_image_sprite_HackRotationSpriteIndexedAnimation.HackRotationSpriteIndexedAnimation, "setFrameToAngle") && __traits(getOverloads, org_allbinary_animation_image_sprite_HackRotationSpriteIndexedAnimation.HackRotationSpriteIndexedAnimation, "setFrameToAngle").length > 0) alias setFrameToAngle = org_allbinary_animation_image_sprite_HackRotationSpriteIndexedAnimation.HackRotationSpriteIndexedAnimation.setFrameToAngle;
    static if (__traits(hasMember, org_allbinary_animation_image_sprite_HackRotationSpriteIndexedAnimation.HackRotationSpriteIndexedAnimation, "setFrame") && __traits(getOverloads, org_allbinary_animation_image_sprite_HackRotationSpriteIndexedAnimation.HackRotationSpriteIndexedAnimation, "setFrame").length > 0) alias setFrame = org_allbinary_animation_image_sprite_HackRotationSpriteIndexedAnimation.HackRotationSpriteIndexedAnimation.setFrame;
    static if (__traits(hasMember, org_allbinary_animation_image_sprite_HackRotationSpriteIndexedAnimation.HackRotationSpriteIndexedAnimation, "adjustFrameToAngle") && __traits(getOverloads, org_allbinary_animation_image_sprite_HackRotationSpriteIndexedAnimation.HackRotationSpriteIndexedAnimation, "adjustFrameToAngle").length > 0) alias adjustFrameToAngle = org_allbinary_animation_image_sprite_HackRotationSpriteIndexedAnimation.HackRotationSpriteIndexedAnimation.adjustFrameToAngle;
    static if (__traits(hasMember, org_allbinary_animation_image_sprite_HackRotationSpriteIndexedAnimation.HackRotationSpriteIndexedAnimation, "adjustFrame") && __traits(getOverloads, org_allbinary_animation_image_sprite_HackRotationSpriteIndexedAnimation.HackRotationSpriteIndexedAnimation, "adjustFrame").length > 0) alias adjustFrame = org_allbinary_animation_image_sprite_HackRotationSpriteIndexedAnimation.HackRotationSpriteIndexedAnimation.adjustFrame;
    

    this(Sprite sprite, Image image, AnimationBehavior animationBehavior)
    {
        super(sprite, image, AngleInfo.getInstance(cast(short) ((cast(int) (AngleFactory.getInstance().TOTAL_ANGLE) / sprite.getRawFrameCount()))), animationBehavior);
        this.angleInfo.adjustAngle(this.sprite.getFrame());
    }
    

    override void nextRotation()
    {
        this.sprite.nextFrame();
        this.angleInfo.adjustAngle(this.sprite.getFrame());
    }
    

    override void previousRotation()
    {
        this.sprite.prevFrame();
        this.angleInfo.adjustAngle(this.sprite.getFrame());
    }
    

    override void setFrameByDirection(Direction direction)
    {
        Angle angle = this.directionUtil.getFrameAngle(direction);
        this.adjustFrameToAngle(angle);
    }
    

    override void setFrameToAngle(Angle angle)
    {
        this.adjustFrameToAngle(angle);
    }
    

    override void setFrame(int index)
    {
        this.sprite.setFrame(index);
        this.angleInfo.adjustAngle(this.getFrame());
    }
    

    override void adjustFrameToAngle(Angle angle)
    {
        this.adjustFrame(angle.getValue());
    }
    

    override void adjustFrame(short angle)
    {
        this.setFrame(this.frameUtil.getFrameForAngle(angle, cast(int) (this.angleInfo.getAngleIncrementInfo().getAngleIncrement())));
    }
}

