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
module org_allbinary_graphics_displayable_screen_ScreenRepaintProcessorFactory;

import jall;
static import javax_microedition_lcdui_Displayable;
static import org_allbinary_J2MEUtil;
static import org_allbinary_canvas_Processor;
static import org_allbinary_graphics_displayable_screen_ScreenRepaintProcessor;

class ScreenRepaintProcessorFactory : JObjectBase
{
    alias Displayable = javax_microedition_lcdui_Displayable.Displayable;
    alias J2MEUtil = org_allbinary_J2MEUtil.J2MEUtil;
    alias Processor = org_allbinary_canvas_Processor.Processor;
    alias ScreenRepaintProcessor = org_allbinary_graphics_displayable_screen_ScreenRepaintProcessor.ScreenRepaintProcessor;
    private static __gshared ScreenRepaintProcessorFactory jcell_instance;
    private static ref ScreenRepaintProcessorFactory instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new ScreenRepaintProcessorFactory();
}
    

    static ScreenRepaintProcessorFactory getInstance()
    {
        return ScreenRepaintProcessorFactory.instance;
    }
    

    this()
    {
    }
    

    Processor create(Displayable displayable)
    {
        if (!J2MEUtil.isJ2ME()) {
            return new ScreenRepaintProcessor(displayable);
        } else {
            return Processor.getInstance();
        }
        return null;
    }
}

