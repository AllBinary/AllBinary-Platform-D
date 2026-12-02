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
module org_allbinary_animation_image_sprite_AllBinaryAdjustedSpriteRotationAnimation;

import jall;
static import javax_microedition_lcdui_Graphics;
static import javax_microedition_lcdui_Image;
static import javax_microedition_lcdui_game_Sprite;
static import org_allbinary_animation_AnimationBehavior;
static import org_allbinary_animation_image_sprite_AllBinarySpriteRotationAnimation;

class AllBinaryAdjustedSpriteRotationAnimation : org_allbinary_animation_image_sprite_AllBinarySpriteRotationAnimation.AllBinarySpriteRotationAnimation
{
    alias Graphics = javax_microedition_lcdui_Graphics.Graphics;
    alias Image = javax_microedition_lcdui_Image.Image;
    alias Sprite = javax_microedition_lcdui_game_Sprite.Sprite;
    alias AnimationBehavior = org_allbinary_animation_AnimationBehavior.AnimationBehavior;
    alias AllBinarySpriteRotationAnimation = org_allbinary_animation_image_sprite_AllBinarySpriteRotationAnimation.AllBinarySpriteRotationAnimation;
    private int dx;
    private int dy;
    static if (__traits(hasMember, org_allbinary_animation_image_sprite_AllBinarySpriteRotationAnimation.AllBinarySpriteRotationAnimation, "paintXY") && __traits(getOverloads, org_allbinary_animation_image_sprite_AllBinarySpriteRotationAnimation.AllBinarySpriteRotationAnimation, "paintXY").length > 0) alias paintXY = org_allbinary_animation_image_sprite_AllBinarySpriteRotationAnimation.AllBinarySpriteRotationAnimation.paintXY;
    

    this(Sprite sprite, Image image, int dx, int dy, AnimationBehavior animationBehavior)
    {
        super(sprite, image, animationBehavior);
        this.dx = dx;
        this.dy = dy;
    }
    

    override void paintXY(Graphics g, int x, int y)
    {
        this.sprite.setPosition(x + this.dx, y + this.dy);
        this.paint(g);
    }
}

