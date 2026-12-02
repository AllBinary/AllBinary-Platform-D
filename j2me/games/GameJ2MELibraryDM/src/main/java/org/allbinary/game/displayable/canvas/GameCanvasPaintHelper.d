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
module org_allbinary_game_displayable_canvas_GameCanvasPaintHelper;

import jall;
static import javax_microedition_lcdui_Graphics;
static import org_allbinary_graphics_paint_ProcessPaintable;
static import org_allbinary_game_displayable_canvas_AllBinaryGameCanvas;

class GameCanvasPaintHelper : org_allbinary_graphics_paint_ProcessPaintable.ProcessPaintable
{
    alias Graphics = javax_microedition_lcdui_Graphics.Graphics;
    alias ProcessPaintable = org_allbinary_graphics_paint_ProcessPaintable.ProcessPaintable;
    alias AllBinaryGameCanvas = org_allbinary_game_displayable_canvas_AllBinaryGameCanvas.AllBinaryGameCanvas;
    private AllBinaryGameCanvas gameCanvas;
    static if (__traits(hasMember, org_allbinary_graphics_paint_ProcessPaintable.ProcessPaintable, "process") && __traits(getOverloads, org_allbinary_graphics_paint_ProcessPaintable.ProcessPaintable, "process").length > 0) alias process = org_allbinary_graphics_paint_ProcessPaintable.ProcessPaintable.process;
    static if (__traits(hasMember, org_allbinary_graphics_paint_ProcessPaintable.ProcessPaintable, "paint") && __traits(getOverloads, org_allbinary_graphics_paint_ProcessPaintable.ProcessPaintable, "paint").length > 0) alias paint = org_allbinary_graphics_paint_ProcessPaintable.ProcessPaintable.paint;
    

    this(AllBinaryGameCanvas gameCanvas)
    {
        this.gameCanvas = gameCanvas;
    }
    

    override void process()
    {
    }
    

    override void paint(Graphics graphics)
    {
        this.gameCanvas.draw(graphics);
    }
}

