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
module org_allbinary_graphics_color_ColorChangeEventHandler;

import jall;
static import org_allbinary_logic_util_event_handler_BasicEventHandler;

class ColorChangeEventHandler : org_allbinary_logic_util_event_handler_BasicEventHandler.BasicEventHandler
{
    alias BasicEventHandler = org_allbinary_logic_util_event_handler_BasicEventHandler.BasicEventHandler;
    private static __gshared ColorChangeEventHandler jcell_eventHandler;
    private static ref ColorChangeEventHandler eventHandler() { jclinit(); return jcell_eventHandler; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_eventHandler = new ColorChangeEventHandler();
}
    

    this()
    {
    }
    

    static ColorChangeEventHandler getInstance()
    {
        return ColorChangeEventHandler.eventHandler;
    }
}

