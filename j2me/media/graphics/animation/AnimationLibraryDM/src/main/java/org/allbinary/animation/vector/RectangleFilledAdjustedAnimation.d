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
module org_allbinary_animation_vector_RectangleFilledAdjustedAnimation;

import jall;
static import javax_microedition_lcdui_Graphics;
static import org_allbinary_graphics_color_BasicColor;
static import org_allbinary_graphics_color_ColorCompositeInterface;
static import org_allbinary_animation_vector_RectangleFilledAnimation;

class RectangleFilledAdjustedAnimation : org_allbinary_animation_vector_RectangleFilledAnimation.RectangleFilledAnimation
{
    alias Graphics = javax_microedition_lcdui_Graphics.Graphics;
    alias BasicColor = org_allbinary_graphics_color_BasicColor.BasicColor;
    alias ColorCompositeInterface = org_allbinary_graphics_color_ColorCompositeInterface.ColorCompositeInterface;
    alias RectangleFilledAnimation = org_allbinary_animation_vector_RectangleFilledAnimation.RectangleFilledAnimation;
    private int offsetX;
    private int offsetY;
    static if (__traits(hasMember, org_allbinary_animation_vector_RectangleFilledAnimation.RectangleFilledAnimation, "nextFrame") && __traits(getOverloads, org_allbinary_animation_vector_RectangleFilledAnimation.RectangleFilledAnimation, "nextFrame").length > 0) alias nextFrame = org_allbinary_animation_vector_RectangleFilledAnimation.RectangleFilledAnimation.nextFrame;
    static if (__traits(hasMember, org_allbinary_animation_vector_RectangleFilledAnimation.RectangleFilledAnimation, "paintXY") && __traits(getOverloads, org_allbinary_animation_vector_RectangleFilledAnimation.RectangleFilledAnimation, "paintXY").length > 0) alias paintXY = org_allbinary_animation_vector_RectangleFilledAnimation.RectangleFilledAnimation.paintXY;
    static if (__traits(hasMember, org_allbinary_animation_vector_RectangleFilledAnimation.RectangleFilledAnimation, "getBasicColorP") && __traits(getOverloads, org_allbinary_animation_vector_RectangleFilledAnimation.RectangleFilledAnimation, "getBasicColorP").length > 0) alias getBasicColorP = org_allbinary_animation_vector_RectangleFilledAnimation.RectangleFilledAnimation.getBasicColorP;
    static if (__traits(hasMember, org_allbinary_animation_vector_RectangleFilledAnimation.RectangleFilledAnimation, "setBasicColorP") && __traits(getOverloads, org_allbinary_animation_vector_RectangleFilledAnimation.RectangleFilledAnimation, "setBasicColorP").length > 0) alias setBasicColorP = org_allbinary_animation_vector_RectangleFilledAnimation.RectangleFilledAnimation.setBasicColorP;
    

    this(int width, int height, int offsetX, int offsetY, BasicColor basicColor)
    {
        super(width, height, basicColor);
        this.offsetX = offsetX;
        this.offsetY = offsetY;
        this.setBasicColorP(basicColor);
    }
    

    override void nextFrame()
    {
    }
    

    override void paintXY(Graphics graphics, int x, int y)
    {
        this.basicSetColorUtil.setBasicColorP3(graphics, this.getBasicColorP(), this.getColor());
        super.paintXY(graphics, x + this.offsetX, y + this.offsetY);
    }
    

    void setOffsetX(int offsetX)
    {
        this.offsetX = offsetX;
    }
    

    void setOffsetY(int offsetY)
    {
        this.offsetY = offsetY;
    }
    

    override BasicColor getBasicColorP()
    {
        return super.getBasicColorP();
    }
    

    override void setBasicColorP(BasicColor basicColor)
    {
        super.setBasicColorP(basicColor);
    }
}

