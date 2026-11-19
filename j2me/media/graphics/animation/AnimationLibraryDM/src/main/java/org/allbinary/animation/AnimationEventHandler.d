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
module org_allbinary_animation_AnimationEventHandler;

import jall;
static import org_allbinary_logic_util_event_handler_BasicEventHandler;

class AnimationEventHandler : org_allbinary_logic_util_event_handler_BasicEventHandler.BasicEventHandler
{
    alias BasicEventHandler = org_allbinary_logic_util_event_handler_BasicEventHandler.BasicEventHandler;
    private static __gshared AnimationEventHandler jcell_eventHandler;
    private static ref AnimationEventHandler eventHandler() { jclinit(); return jcell_eventHandler; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_eventHandler = new AnimationEventHandler();
}
    

    this()
    {
    }
    

    static AnimationEventHandler getInstance()
    {
        return AnimationEventHandler.eventHandler;
    }
}

