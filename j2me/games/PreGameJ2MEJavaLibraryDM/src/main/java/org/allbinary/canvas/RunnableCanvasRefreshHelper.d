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
module org_allbinary_canvas_RunnableCanvasRefreshHelper;

import jall;
static import org_allbinary_graphics_displayable_MyCanvas;
static import org_allbinary_canvas_Processor;

class RunnableCanvasRefreshHelper : org_allbinary_canvas_Processor.Processor
{
    alias MyCanvas = org_allbinary_graphics_displayable_MyCanvas.MyCanvas;
    alias Processor = org_allbinary_canvas_Processor.Processor;
    private MyCanvas runnableCanvas;
    static if (__traits(hasMember, org_allbinary_canvas_Processor.Processor, "process") && __traits(getOverloads, org_allbinary_canvas_Processor.Processor, "process").length > 0) alias process = org_allbinary_canvas_Processor.Processor.process;
    

    this(MyCanvas runnableCanvas)
    {
        this.runnableCanvas = runnableCanvas;
    }
    

    override void process()
    {
        this.runnableCanvas.repaint();
    }
}

