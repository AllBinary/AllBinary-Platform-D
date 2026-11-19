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
module org_allbinary_game_input_mapping_event_NullInputMappingEventListener;

import jall;
static import org_allbinary_logic_util_event_AllBinaryEventObject;
static import org_allbinary_game_input_mapping_event_InputMappingEventListenerInterface;
static import org_allbinary_game_input_mapping_event_InputMappingEvent;

class NullInputMappingEventListener : JObjectBase, org_allbinary_game_input_mapping_event_InputMappingEventListenerInterface.InputMappingEventListenerInterface
{
    alias AllBinaryEventObject = org_allbinary_logic_util_event_AllBinaryEventObject.AllBinaryEventObject;
    alias InputMappingEventListenerInterface = org_allbinary_game_input_mapping_event_InputMappingEventListenerInterface.InputMappingEventListenerInterface;
    alias InputMappingEvent = org_allbinary_game_input_mapping_event_InputMappingEvent.InputMappingEvent;
    private static __gshared NullInputMappingEventListener jcell_NULL_INPUT_MAPPING_EVENT_LISTENER;
    static ref NullInputMappingEventListener NULL_INPUT_MAPPING_EVENT_LISTENER() { jclinit(); return jcell_NULL_INPUT_MAPPING_EVENT_LISTENER; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_NULL_INPUT_MAPPING_EVENT_LISTENER = new NullInputMappingEventListener();
}
    

    void onInputMappingEvent(InputMappingEvent inputMappingEvent)
    {
    }
    

    void onEvent(AllBinaryEventObject eventObject)
    {
    }
}

