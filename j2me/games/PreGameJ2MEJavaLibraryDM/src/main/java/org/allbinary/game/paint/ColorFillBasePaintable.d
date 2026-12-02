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
module org_allbinary_game_paint_ColorFillBasePaintable;

import jall;
static import javax_microedition_lcdui_Graphics;
static import org_allbinary_graphics_color_BasicColor;
static import org_allbinary_graphics_color_BasicColorFactory;
static import org_allbinary_graphics_color_ColorCompositeInterface;
static import org_allbinary_graphics_paint_Paintable;

class ColorFillBasePaintable : org_allbinary_graphics_paint_Paintable.Paintable, org_allbinary_graphics_color_ColorCompositeInterface.ColorCompositeInterface
{
    alias Graphics = javax_microedition_lcdui_Graphics.Graphics;
    alias BasicColor = org_allbinary_graphics_color_BasicColor.BasicColor;
    alias BasicColorFactory = org_allbinary_graphics_color_BasicColorFactory.BasicColorFactory;
    alias ColorCompositeInterface = org_allbinary_graphics_color_ColorCompositeInterface.ColorCompositeInterface;
    alias Paintable = org_allbinary_graphics_paint_Paintable.Paintable;
    BasicColor basicColor;
    int colorP;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_ColorFillBasePaintable()
{
    this.basicColor = BasicColorFactory.getInstance().WHITE;
}
    static if (__traits(hasMember, org_allbinary_graphics_paint_Paintable.Paintable, "setBasicColorP") && __traits(getOverloads, org_allbinary_graphics_paint_Paintable.Paintable, "setBasicColorP").length > 0) alias setBasicColorP = org_allbinary_graphics_paint_Paintable.Paintable.setBasicColorP;
    static if (__traits(hasMember, org_allbinary_graphics_paint_Paintable.Paintable, "paint") && __traits(getOverloads, org_allbinary_graphics_paint_Paintable.Paintable, "paint").length > 0) alias paint = org_allbinary_graphics_paint_Paintable.Paintable.paint;
    

    this(BasicColor basicColor)
    {
        this.jfields_ColorFillBasePaintable();
        this.setBasicColorP(basicColor);
    }
    

    override void setBasicColorP(BasicColor basicColor)
    {
        this.basicColor = basicColor;
        this.setColor(this.getBasicColorP().intValue());
    }
    

    BasicColor getBasicColorP()
    {
        return this.basicColor;
    }
    

    int getColor()
    {
        return this.colorP;
    }
    

    void setColor(int color)
    {
        this.colorP = color;
    }
    

    override void paint(Graphics graphics)
    {
    }
}

