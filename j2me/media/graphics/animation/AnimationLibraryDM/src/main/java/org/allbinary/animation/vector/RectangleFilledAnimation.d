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
module org_allbinary_animation_vector_RectangleFilledAnimation;

import jall;
static import javax_microedition_lcdui_Graphics;
static import org_allbinary_animation_Animation;
static import org_allbinary_graphics_color_BasicColor;
static import org_allbinary_graphics_color_ColorCompositeInterface;

class RectangleFilledAnimation : org_allbinary_animation_Animation.Animation, org_allbinary_graphics_color_ColorCompositeInterface.ColorCompositeInterface
{
    alias Graphics = javax_microedition_lcdui_Graphics.Graphics;
    alias Animation = org_allbinary_animation_Animation.Animation;
    alias BasicColor = org_allbinary_graphics_color_BasicColor.BasicColor;
    alias ColorCompositeInterface = org_allbinary_graphics_color_ColorCompositeInterface.ColorCompositeInterface;
    int widthP;
    int heightP;
    static if (__traits(hasMember, org_allbinary_animation_Animation.Animation, "nextFrame") && __traits(getOverloads, org_allbinary_animation_Animation.Animation, "nextFrame").length > 0) alias nextFrame = org_allbinary_animation_Animation.Animation.nextFrame;
    static if (__traits(hasMember, org_allbinary_animation_Animation.Animation, "paintXY") && __traits(getOverloads, org_allbinary_animation_Animation.Animation, "paintXY").length > 0) alias paintXY = org_allbinary_animation_Animation.Animation.paintXY;
    static if (__traits(hasMember, org_allbinary_animation_Animation.Animation, "getBasicColorP") && __traits(getOverloads, org_allbinary_animation_Animation.Animation, "getBasicColorP").length > 0) alias getBasicColorP = org_allbinary_animation_Animation.Animation.getBasicColorP;
    static if (__traits(hasMember, org_allbinary_animation_Animation.Animation, "setBasicColorP") && __traits(getOverloads, org_allbinary_animation_Animation.Animation, "setBasicColorP").length > 0) alias setBasicColorP = org_allbinary_animation_Animation.Animation.setBasicColorP;
    

    this(int width, int height, BasicColor basicColor)
    {
        this.widthP = width;
        this.heightP = height;
        this.setBasicColorP(basicColor);
    }
    

    override void nextFrame()
    {
    }
    

    override void paintXY(Graphics graphics, int x, int y)
    {
        this.basicSetColorUtil.setBasicColorP3(graphics, this.getBasicColorP(), this.getColor());
        graphics.fillRect(x, y, this.widthP, this.heightP);
    }
    

    void setWidth(int width)
    {
        this.widthP = width;
    }
    

    void setHeight(int height)
    {
        this.heightP = height;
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

