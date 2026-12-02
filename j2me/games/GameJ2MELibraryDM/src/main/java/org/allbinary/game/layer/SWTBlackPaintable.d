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
module org_allbinary_game_layer_SWTBlackPaintable;

import jall;
static import javax_microedition_lcdui_Graphics;
static import org_allbinary_graphics_color_BasicColor;
static import org_allbinary_graphics_color_BasicColorFactory;
static import org_allbinary_graphics_color_BasicColorSetUtil;
static import org_allbinary_graphics_paint_Paintable;

class SWTBlackPaintable : org_allbinary_graphics_paint_Paintable.Paintable
{
    alias Graphics = javax_microedition_lcdui_Graphics.Graphics;
    alias BasicColor = org_allbinary_graphics_color_BasicColor.BasicColor;
    alias BasicColorFactory = org_allbinary_graphics_color_BasicColorFactory.BasicColorFactory;
    alias BasicColorSetUtil = org_allbinary_graphics_color_BasicColorSetUtil.BasicColorSetUtil;
    alias Paintable = org_allbinary_graphics_paint_Paintable.Paintable;
    private BasicColorSetUtil basicSetColorUtil;
    private BasicColor BLACK;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_SWTBlackPaintable()
{
    this.basicSetColorUtil = BasicColorSetUtil.getInstance();
    this.BLACK = BasicColorFactory.getInstance().BLACK;
}

this()
{
    this.jfields_SWTBlackPaintable();
}
    static if (__traits(hasMember, org_allbinary_graphics_paint_Paintable.Paintable, "paint") && __traits(getOverloads, org_allbinary_graphics_paint_Paintable.Paintable, "paint").length > 0) alias paint = org_allbinary_graphics_paint_Paintable.Paintable.paint;
    

    override void paint(Graphics graphics)
    {
        this.basicSetColorUtil.setBasicColorP(graphics, this.BLACK);
    }
}

