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
module org_allbinary_graphics_canvas_transition_progress_ProgressPaintable;

import jall;
static import javax_microedition_lcdui_Graphics;
static import org_allbinary_graphics_paint_Paintable;
static import org_allbinary_graphics_canvas_transition_progress_ProgressCanvas;

class ProgressPaintable : org_allbinary_graphics_paint_Paintable.Paintable
{
    alias Graphics = javax_microedition_lcdui_Graphics.Graphics;
    alias Paintable = org_allbinary_graphics_paint_Paintable.Paintable;
    alias ProgressCanvas = org_allbinary_graphics_canvas_transition_progress_ProgressCanvas.ProgressCanvas;
    private ProgressCanvas progressCanvas;
    static if (__traits(hasMember, org_allbinary_graphics_paint_Paintable.Paintable, "paint") && __traits(getOverloads, org_allbinary_graphics_paint_Paintable.Paintable, "paint").length > 0) alias paint = org_allbinary_graphics_paint_Paintable.Paintable.paint;
    

    this(ProgressCanvas progressCanvas)
    {
        this.progressCanvas = progressCanvas;
    }
    

    override void paint(Graphics graphics)
    {
        this.progressCanvas.paint2(graphics);
    }
}

