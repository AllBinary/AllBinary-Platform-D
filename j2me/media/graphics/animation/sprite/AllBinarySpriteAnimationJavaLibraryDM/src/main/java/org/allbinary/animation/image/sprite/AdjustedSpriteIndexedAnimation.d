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
module org_allbinary_animation_image_sprite_AdjustedSpriteIndexedAnimation;

import jall;
static import javax_microedition_lcdui_Graphics;
static import javax_microedition_lcdui_Image;
static import javax_microedition_lcdui_game_Sprite;
static import org_allbinary_animation_AnimationBehavior;
static import org_allbinary_graphics_color_BasicColor;
static import org_allbinary_animation_image_sprite_SpriteIndexedAnimation;

class AdjustedSpriteIndexedAnimation : org_allbinary_animation_image_sprite_SpriteIndexedAnimation.SpriteIndexedAnimation
{
    alias Graphics = javax_microedition_lcdui_Graphics.Graphics;
    alias Image = javax_microedition_lcdui_Image.Image;
    alias Sprite = javax_microedition_lcdui_game_Sprite.Sprite;
    alias AnimationBehavior = org_allbinary_animation_AnimationBehavior.AnimationBehavior;
    alias BasicColor = org_allbinary_graphics_color_BasicColor.BasicColor;
    alias SpriteIndexedAnimation = org_allbinary_animation_image_sprite_SpriteIndexedAnimation.SpriteIndexedAnimation;
    private int dx;
    private int dy;
    static if (__traits(hasMember, org_allbinary_animation_image_sprite_SpriteIndexedAnimation.SpriteIndexedAnimation, "paintFrame") && __traits(getOverloads, org_allbinary_animation_image_sprite_SpriteIndexedAnimation.SpriteIndexedAnimation, "paintFrame").length > 0) alias paintFrame = org_allbinary_animation_image_sprite_SpriteIndexedAnimation.SpriteIndexedAnimation.paintFrame;
    static if (__traits(hasMember, org_allbinary_animation_image_sprite_SpriteIndexedAnimation.SpriteIndexedAnimation, "paintXY") && __traits(getOverloads, org_allbinary_animation_image_sprite_SpriteIndexedAnimation.SpriteIndexedAnimation, "paintXY").length > 0) alias paintXY = org_allbinary_animation_image_sprite_SpriteIndexedAnimation.SpriteIndexedAnimation.paintXY;
    static if (__traits(hasMember, org_allbinary_animation_image_sprite_SpriteIndexedAnimation.SpriteIndexedAnimation, "paint") && __traits(getOverloads, org_allbinary_animation_image_sprite_SpriteIndexedAnimation.SpriteIndexedAnimation, "paint").length > 0) alias paint = org_allbinary_animation_image_sprite_SpriteIndexedAnimation.SpriteIndexedAnimation.paint;
    

    this(Sprite sprite, Image image, BasicColor[] basicColorArray, int dx, int dy, AnimationBehavior animationBehavior)
    {
        super(sprite, image, basicColorArray, animationBehavior);
        this.dx = dx;
        this.dy = dy;
    }
    

    override void paintFrame(Graphics graphics, int frame, int x, int y)
    {
        this.setFrame(frame);
        this.sprite.setPosition(x + this.dx, y + this.dy);
        super.paint(graphics);
    }
    

    override void paintXY(Graphics g, int x, int y)
    {
        this.sprite.setPosition(x + this.dx, y + this.dy);
        super.paint(g);
    }
    

    override void paint(Graphics g)
    {
        this.sprite.setPosition(this.dx, this.dy);
        super.paint(g);
    }
}

