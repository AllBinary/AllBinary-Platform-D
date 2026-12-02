/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2022 AllBinary 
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
module org_allbinary_animation_image_AdjustedImageAnimation;

import jall;
static import javax_microedition_lcdui_Graphics;
static import javax_microedition_lcdui_Image;
static import org_allbinary_animation_AnimationBehavior;
static import org_allbinary_animation_image_ImageAnimation;

class AdjustedImageAnimation : org_allbinary_animation_image_ImageAnimation.ImageAnimation
{
    alias Graphics = javax_microedition_lcdui_Graphics.Graphics;
    alias Image = javax_microedition_lcdui_Image.Image;
    alias AnimationBehavior = org_allbinary_animation_AnimationBehavior.AnimationBehavior;
    alias ImageAnimation = org_allbinary_animation_image_ImageAnimation.ImageAnimation;
    private int dx;
    private int dy;
    static if (__traits(hasMember, org_allbinary_animation_image_ImageAnimation.ImageAnimation, "paintXY") && __traits(getOverloads, org_allbinary_animation_image_ImageAnimation.ImageAnimation, "paintXY").length > 0) alias paintXY = org_allbinary_animation_image_ImageAnimation.ImageAnimation.paintXY;
    static if (__traits(hasMember, org_allbinary_animation_image_ImageAnimation.ImageAnimation, "setDx") && __traits(getOverloads, org_allbinary_animation_image_ImageAnimation.ImageAnimation, "setDx").length > 0) alias setDx = org_allbinary_animation_image_ImageAnimation.ImageAnimation.setDx;
    static if (__traits(hasMember, org_allbinary_animation_image_ImageAnimation.ImageAnimation, "getDx") && __traits(getOverloads, org_allbinary_animation_image_ImageAnimation.ImageAnimation, "getDx").length > 0) alias getDx = org_allbinary_animation_image_ImageAnimation.ImageAnimation.getDx;
    static if (__traits(hasMember, org_allbinary_animation_image_ImageAnimation.ImageAnimation, "setDy") && __traits(getOverloads, org_allbinary_animation_image_ImageAnimation.ImageAnimation, "setDy").length > 0) alias setDy = org_allbinary_animation_image_ImageAnimation.ImageAnimation.setDy;
    static if (__traits(hasMember, org_allbinary_animation_image_ImageAnimation.ImageAnimation, "getDy") && __traits(getOverloads, org_allbinary_animation_image_ImageAnimation.ImageAnimation, "getDy").length > 0) alias getDy = org_allbinary_animation_image_ImageAnimation.ImageAnimation.getDy;
    

    this(Image image, int dx, int dy, AnimationBehavior animationBehavior)
    {
        super(image, animationBehavior);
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

