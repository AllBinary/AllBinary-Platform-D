/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2022 AllBinary 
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
module org_allbinary_logic_util_event_EventStrings;

import jall;

class EventStrings : JObjectBase
{
    string PERFORMANCE_MESSAGE = "Use Custom onEvent Methods for needed optimization";
    string TOTAL_LISTENERS = "Total Listeners: ";
    string LISTENER_LABEL = " Listener: ";
    string FIRE_EVENT = "fireEvent";
    private static __gshared EventStrings jcell_instance;
    private static ref EventStrings instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new EventStrings();
}
    

    static EventStrings getInstance()
    {
        return EventStrings.instance;
    }
}

