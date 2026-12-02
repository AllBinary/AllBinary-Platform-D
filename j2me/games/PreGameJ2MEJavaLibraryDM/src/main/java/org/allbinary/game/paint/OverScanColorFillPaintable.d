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
module org_allbinary_game_paint_OverScanColorFillPaintable;

import jall;
static import javax_microedition_lcdui_Graphics;
static import org_allbinary_graphics_color_BasicColor;
static import org_allbinary_game_paint_ColorFillPaintable;

class OverScanColorFillPaintable : org_allbinary_game_paint_ColorFillPaintable.ColorFillPaintable
{
    alias Graphics = javax_microedition_lcdui_Graphics.Graphics;
    alias BasicColor = org_allbinary_graphics_color_BasicColor.BasicColor;
    alias ColorFillPaintable = org_allbinary_game_paint_ColorFillPaintable.ColorFillPaintable;
    static if (__traits(hasMember, org_allbinary_game_paint_ColorFillPaintable.ColorFillPaintable, "paint") && __traits(getOverloads, org_allbinary_game_paint_ColorFillPaintable.ColorFillPaintable, "paint").length > 0) alias paint = org_allbinary_game_paint_ColorFillPaintable.ColorFillPaintable.paint;
    

    this(BasicColor basicColor)
    {
        super(basicColor);
    }
    

    override void paint(Graphics graphics)
    {
        graphics.setColor(this.colorP);
        graphics.fillRect(-graphics.getClipX(), -graphics.getClipY(), this.displayInfoSingleton.getLastWidth() + (graphics.getClipX() * 2), this.displayInfoSingleton.getLastHeight() + (graphics.getClipY() * 2));
    }
}

