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
module org_allbinary_game_paint_ColorFillPaintable;

import jall;
static import javax_microedition_lcdui_Graphics;
static import org_allbinary_graphics_color_BasicColor;
static import org_allbinary_graphics_displayable_DisplayInfoSingleton;
static import org_allbinary_game_paint_ColorFillBasePaintable;

class ColorFillPaintable : org_allbinary_game_paint_ColorFillBasePaintable.ColorFillBasePaintable
{
    alias Graphics = javax_microedition_lcdui_Graphics.Graphics;
    alias BasicColor = org_allbinary_graphics_color_BasicColor.BasicColor;
    alias DisplayInfoSingleton = org_allbinary_graphics_displayable_DisplayInfoSingleton.DisplayInfoSingleton;
    alias ColorFillBasePaintable = org_allbinary_game_paint_ColorFillBasePaintable.ColorFillBasePaintable;
    DisplayInfoSingleton displayInfoSingleton;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_ColorFillPaintable()
{
    this.displayInfoSingleton = DisplayInfoSingleton.getInstance();
}
    static if (__traits(hasMember, org_allbinary_game_paint_ColorFillBasePaintable.ColorFillBasePaintable, "paint") && __traits(getOverloads, org_allbinary_game_paint_ColorFillBasePaintable.ColorFillBasePaintable, "paint").length > 0) alias paint = org_allbinary_game_paint_ColorFillBasePaintable.ColorFillBasePaintable.paint;
    

    this(BasicColor basicColor)
    {
        super(basicColor);
        this.jfields_ColorFillPaintable();
    }
    

    override void paint(Graphics graphics)
    {
        graphics.setColor(this.colorP);
        graphics.fillRect(0, 0, this.displayInfoSingleton.getLastWidth(), this.displayInfoSingleton.getLastHeight());
    }
}

