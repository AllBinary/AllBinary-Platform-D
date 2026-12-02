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
module org_allbinary_graphics_displayable_screen_ScreenRepaintProcessor;

import jall;
static import javax_microedition_lcdui_Displayable;
static import org_allbinary_canvas_Processor;
static import org_allbinary_graphics_displayable_screen_ScreenRepaintUtil;

class ScreenRepaintProcessor : org_allbinary_canvas_Processor.Processor
{
    alias Displayable = javax_microedition_lcdui_Displayable.Displayable;
    alias Processor = org_allbinary_canvas_Processor.Processor;
    alias ScreenRepaintUtil = org_allbinary_graphics_displayable_screen_ScreenRepaintUtil.ScreenRepaintUtil;
    private Displayable displayable;
    static if (__traits(hasMember, org_allbinary_canvas_Processor.Processor, "process") && __traits(getOverloads, org_allbinary_canvas_Processor.Processor, "process").length > 0) alias process = org_allbinary_canvas_Processor.Processor.process;
    

    this(Displayable displayable)
    {
        this.displayable = displayable;
    }
    

    override void process()
    {
        ScreenRepaintUtil.repaint(this.displayable);
    }
}

