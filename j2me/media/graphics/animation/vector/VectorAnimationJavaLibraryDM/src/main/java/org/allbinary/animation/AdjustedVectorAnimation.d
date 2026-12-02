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
module org_allbinary_animation_AdjustedVectorAnimation;

import jall;
static import javax_microedition_lcdui_Graphics;
static import org_allbinary_graphics_color_BasicColor;
static import org_allbinary_animation_VectorAnimation;
static import org_allbinary_animation_AnimationBehavior;

class AdjustedVectorAnimation : org_allbinary_animation_VectorAnimation.VectorAnimation
{
    alias Graphics = javax_microedition_lcdui_Graphics.Graphics;
    alias BasicColor = org_allbinary_graphics_color_BasicColor.BasicColor;
    alias VectorAnimation = org_allbinary_animation_VectorAnimation.VectorAnimation;
    alias AnimationBehavior = org_allbinary_animation_AnimationBehavior.AnimationBehavior;
    private int dx;
    private int dy;
    static if (__traits(hasMember, org_allbinary_animation_VectorAnimation.VectorAnimation, "paintXY") && __traits(getOverloads, org_allbinary_animation_VectorAnimation.VectorAnimation, "paintXY").length > 0) alias paintXY = org_allbinary_animation_VectorAnimation.VectorAnimation.paintXY;
    

    this(int[][][] currentPoints, BasicColor basicColor, int dx, int dy, AnimationBehavior animationBehavior)
    {
        super(currentPoints, basicColor, animationBehavior);
        this.dx = dx;
        this.dy = dy;
    }
    

    override void paintXY(Graphics graphics, int x, int y)
    {
        super.paintXY(graphics, x + this.dx, y + this.dy);
    }
}

