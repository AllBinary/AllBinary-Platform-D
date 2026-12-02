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
module org_allbinary_animation_image_AdjustedImageArrayAnimation;

import jall;
static import javax_microedition_lcdui_Graphics;
static import javax_microedition_lcdui_Image;
static import org_allbinary_animation_AnimationBehavior;
static import org_allbinary_animation_image_ImageArrayAnimation;

class AdjustedImageArrayAnimation : org_allbinary_animation_image_ImageArrayAnimation.ImageArrayAnimation
{
    alias Graphics = javax_microedition_lcdui_Graphics.Graphics;
    alias Image = javax_microedition_lcdui_Image.Image;
    alias AnimationBehavior = org_allbinary_animation_AnimationBehavior.AnimationBehavior;
    alias ImageArrayAnimation = org_allbinary_animation_image_ImageArrayAnimation.ImageArrayAnimation;
    private int dx;
    private int dy;
    static if (__traits(hasMember, org_allbinary_animation_image_ImageArrayAnimation.ImageArrayAnimation, "paintXY") && __traits(getOverloads, org_allbinary_animation_image_ImageArrayAnimation.ImageArrayAnimation, "paintXY").length > 0) alias paintXY = org_allbinary_animation_image_ImageArrayAnimation.ImageArrayAnimation.paintXY;
    static if (__traits(hasMember, org_allbinary_animation_image_ImageArrayAnimation.ImageArrayAnimation, "setDx") && __traits(getOverloads, org_allbinary_animation_image_ImageArrayAnimation.ImageArrayAnimation, "setDx").length > 0) alias setDx = org_allbinary_animation_image_ImageArrayAnimation.ImageArrayAnimation.setDx;
    static if (__traits(hasMember, org_allbinary_animation_image_ImageArrayAnimation.ImageArrayAnimation, "getDx") && __traits(getOverloads, org_allbinary_animation_image_ImageArrayAnimation.ImageArrayAnimation, "getDx").length > 0) alias getDx = org_allbinary_animation_image_ImageArrayAnimation.ImageArrayAnimation.getDx;
    static if (__traits(hasMember, org_allbinary_animation_image_ImageArrayAnimation.ImageArrayAnimation, "setDy") && __traits(getOverloads, org_allbinary_animation_image_ImageArrayAnimation.ImageArrayAnimation, "setDy").length > 0) alias setDy = org_allbinary_animation_image_ImageArrayAnimation.ImageArrayAnimation.setDy;
    static if (__traits(hasMember, org_allbinary_animation_image_ImageArrayAnimation.ImageArrayAnimation, "getDy") && __traits(getOverloads, org_allbinary_animation_image_ImageArrayAnimation.ImageArrayAnimation, "getDy").length > 0) alias getDy = org_allbinary_animation_image_ImageArrayAnimation.ImageArrayAnimation.getDy;
    

    this(Image[] imageArray, int dx, int dy, AnimationBehavior animationBehavior)
    {
        super(imageArray, animationBehavior);
        this.init_(dx, dy);
    }
    

    void init_(int dx, int dy)
    {
        this.setDx(dx);
        this.setDy(dy);
    }
    

    override void paintXY(Graphics graphics, int x, int y)
    {
        super.paintXY(graphics, x + this.dx, y + this.dy);
    }
    

    override void setDx(int dx)
    {
        this.dx = dx;
    }
    

    override int getDx()
    {
        return this.dx;
    }
    

    override void setDy(int dy)
    {
        this.dy = dy;
    }
    

    override int getDy()
    {
        return this.dy;
    }
}

