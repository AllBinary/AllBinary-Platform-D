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
module org_allbinary_animation_vector_AdjustedCircleAnimation;

import jall;
static import javax_microedition_lcdui_Graphics;
static import org_allbinary_AndroidUtil;
static import org_allbinary_graphics_color_BasicColor;
static import org_allbinary_animation_vector_CircleAnimation;

class AdjustedCircleAnimation : org_allbinary_animation_vector_CircleAnimation.CircleAnimation
{
    alias Graphics = javax_microedition_lcdui_Graphics.Graphics;
    alias AndroidUtil = org_allbinary_AndroidUtil.AndroidUtil;
    alias BasicColor = org_allbinary_graphics_color_BasicColor.BasicColor;
    alias CircleAnimation = org_allbinary_animation_vector_CircleAnimation.CircleAnimation;
    private int xAdjustment;
    private int yAdjustment;
    static if (__traits(hasMember, org_allbinary_animation_vector_CircleAnimation.CircleAnimation, "paintXY") && __traits(getOverloads, org_allbinary_animation_vector_CircleAnimation.CircleAnimation, "paintXY").length > 0) alias paintXY = org_allbinary_animation_vector_CircleAnimation.CircleAnimation.paintXY;
    

    static AdjustedCircleAnimation createAnimation(int width, int height, int xAdjustment, int yAdjustment, BasicColor basicColor)
    {
        AdjustedCircleAnimation adjustedCircleAnimation = new AdjustedCircleAnimation(width, height, basicColor);
        adjustedCircleAnimation.initXY(xAdjustment, yAdjustment);
        return adjustedCircleAnimation;
    }
    

    static AdjustedCircleAnimation createW(int width, int height, int innerWidth, BasicColor basicColor)
    {
        AdjustedCircleAnimation adjustedCircleAnimation = new AdjustedCircleAnimation(width, height, basicColor);
        adjustedCircleAnimation.init_(innerWidth);
        return adjustedCircleAnimation;
    }
    

    this(int width, int height, BasicColor basicColor)
    {
        super(width, height, basicColor);
    }
    

    private void initXY(int xAdjustment, int yAdjustment)
    {
        this.xAdjustment = xAdjustment;
        this.yAdjustment = yAdjustment;
    }
    

    private void init_(int innerWidth)
    {
        if (AndroidUtil.isAndroid()) {
            int widthPortion = (((innerWidth / 3) * 10) / 7);
            this.xAdjustment = -((this.width >> 1) - widthPortion);
            this.yAdjustment = this.xAdjustment;
        } else {
            this.xAdjustment = -((this.width >> 1) - innerWidth);
            this.yAdjustment = this.xAdjustment;
        }
    }
    

    override void paintXY(Graphics graphics, int x, int y)
    {
        this.basicSetColorUtil.setBasicColorP3(graphics, this.getBasicColorP(), this.getColor());
        graphics.drawArc(x + this.xAdjustment, y + this.yAdjustment, this.width, this.height, 0, this.TOTAL_ANGLE);
    }
}

