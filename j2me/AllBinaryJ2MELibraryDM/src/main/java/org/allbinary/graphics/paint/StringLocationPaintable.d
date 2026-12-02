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
module org_allbinary_graphics_paint_StringLocationPaintable;

import jall;
static import javax_microedition_lcdui_Graphics;
static import org_allbinary_graphics_paint_LocationPaintable;

class StringLocationPaintable : org_allbinary_graphics_paint_LocationPaintable.LocationPaintable
{
    alias Graphics = javax_microedition_lcdui_Graphics.Graphics;
    alias LocationPaintable = org_allbinary_graphics_paint_LocationPaintable.LocationPaintable;
    private string value;
    static if (__traits(hasMember, org_allbinary_graphics_paint_LocationPaintable.LocationPaintable, "paintXY") && __traits(getOverloads, org_allbinary_graphics_paint_LocationPaintable.LocationPaintable, "paintXY").length > 0) alias paintXY = org_allbinary_graphics_paint_LocationPaintable.LocationPaintable.paintXY;
    

    this(string value)
    {
        this.value = value;
    }
    

    override void paintXY(Graphics graphics, int x, int y)
    {
        graphics.drawString(this.value, x, y, 0);
    }
}

