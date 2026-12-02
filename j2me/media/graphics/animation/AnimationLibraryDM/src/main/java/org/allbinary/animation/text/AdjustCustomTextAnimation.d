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
module org_allbinary_animation_text_AdjustCustomTextAnimation;

import jall;
static import javax_microedition_lcdui_Graphics;
static import org_allbinary_animation_AnimationBehavior;
static import org_allbinary_animation_text_CustomTextAnimation;

class AdjustCustomTextAnimation : org_allbinary_animation_text_CustomTextAnimation.CustomTextAnimation
{
    alias Graphics = javax_microedition_lcdui_Graphics.Graphics;
    alias AnimationBehavior = org_allbinary_animation_AnimationBehavior.AnimationBehavior;
    alias CustomTextAnimation = org_allbinary_animation_text_CustomTextAnimation.CustomTextAnimation;
    private int dx;
    private int dy;
    static if (__traits(hasMember, org_allbinary_animation_text_CustomTextAnimation.CustomTextAnimation, "getDx") && __traits(getOverloads, org_allbinary_animation_text_CustomTextAnimation.CustomTextAnimation, "getDx").length > 0) alias getDx = org_allbinary_animation_text_CustomTextAnimation.CustomTextAnimation.getDx;
    static if (__traits(hasMember, org_allbinary_animation_text_CustomTextAnimation.CustomTextAnimation, "setDx") && __traits(getOverloads, org_allbinary_animation_text_CustomTextAnimation.CustomTextAnimation, "setDx").length > 0) alias setDx = org_allbinary_animation_text_CustomTextAnimation.CustomTextAnimation.setDx;
    static if (__traits(hasMember, org_allbinary_animation_text_CustomTextAnimation.CustomTextAnimation, "getDy") && __traits(getOverloads, org_allbinary_animation_text_CustomTextAnimation.CustomTextAnimation, "getDy").length > 0) alias getDy = org_allbinary_animation_text_CustomTextAnimation.CustomTextAnimation.getDy;
    static if (__traits(hasMember, org_allbinary_animation_text_CustomTextAnimation.CustomTextAnimation, "setDy") && __traits(getOverloads, org_allbinary_animation_text_CustomTextAnimation.CustomTextAnimation, "setDy").length > 0) alias setDy = org_allbinary_animation_text_CustomTextAnimation.CustomTextAnimation.setDy;
    static if (__traits(hasMember, org_allbinary_animation_text_CustomTextAnimation.CustomTextAnimation, "paintXY") && __traits(getOverloads, org_allbinary_animation_text_CustomTextAnimation.CustomTextAnimation, "paintXY").length > 0) alias paintXY = org_allbinary_animation_text_CustomTextAnimation.CustomTextAnimation.paintXY;
    

    this(string text, int fontSize, int dx, int dy, AnimationBehavior animationBehavior)
    {
        super(text, fontSize, animationBehavior);
        this.dx = dx;
        this.dy = dy;
    }
    

    override int getDx()
    {
        return this.dx;
    }
    

    override void setDx(int dx)
    {
        this.dx = dx;
    }
    

    override int getDy()
    {
        return this.dy;
    }
    

    override void setDy(int dy)
    {
        this.dy = dy;
    }
    

    override void paintXY(Graphics graphics, int x, int y)
    {
        super.paintXY(graphics, x + this.dx, y + this.dy);
    }
}

