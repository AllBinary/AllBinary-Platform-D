/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2025 AllBinary 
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
module org_allbinary_logic_util_event_NullEventListener;

import jall;
static import org_allbinary_logic_util_event_EventListenerInterface;
static import org_allbinary_logic_util_event_AllBinaryEventObject;

class NullEventListener : JObjectBase, org_allbinary_logic_util_event_EventListenerInterface.EventListenerInterface
{
    alias EventListenerInterface = org_allbinary_logic_util_event_EventListenerInterface.EventListenerInterface;
    alias AllBinaryEventObject = org_allbinary_logic_util_event_AllBinaryEventObject.AllBinaryEventObject;
    private static __gshared NullEventListener jcell_NULL_EVENT_LISTENER;
    static ref NullEventListener NULL_EVENT_LISTENER() { jclinit(); return jcell_NULL_EVENT_LISTENER; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_NULL_EVENT_LISTENER = new NullEventListener();
}
    

    void onEvent(AllBinaryEventObject eventObject)
    {
    }
}

