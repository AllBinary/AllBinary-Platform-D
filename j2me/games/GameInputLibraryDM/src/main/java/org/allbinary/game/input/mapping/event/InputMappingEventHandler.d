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
module org_allbinary_game_input_mapping_event_InputMappingEventHandler;

import jall;
static import org_allbinary_logic_util_event_AllBinaryEventObject;
static import org_allbinary_logic_util_event_EventListenerInterface;
static import org_allbinary_logic_util_event_handler_BasicEventHandler;
static import org_allbinary_game_input_mapping_event_InputMappingEventListenerInterface;
static import org_allbinary_game_input_mapping_event_InputMappingEvent;

class InputMappingEventHandler : org_allbinary_logic_util_event_handler_BasicEventHandler.BasicEventHandler
{
    alias AllBinaryEventObject = org_allbinary_logic_util_event_AllBinaryEventObject.AllBinaryEventObject;
    alias EventListenerInterface = org_allbinary_logic_util_event_EventListenerInterface.EventListenerInterface;
    alias BasicEventHandler = org_allbinary_logic_util_event_handler_BasicEventHandler.BasicEventHandler;
    alias InputMappingEventListenerInterface = org_allbinary_game_input_mapping_event_InputMappingEventListenerInterface.InputMappingEventListenerInterface;
    alias InputMappingEvent = org_allbinary_game_input_mapping_event_InputMappingEvent.InputMappingEvent;
    private static __gshared InputMappingEventHandler jcell_gameKeyEventHandler;
    private static ref InputMappingEventHandler gameKeyEventHandler() { jclinit(); return jcell_gameKeyEventHandler; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_gameKeyEventHandler = new InputMappingEventHandler();
}
    static if (__traits(hasMember, org_allbinary_logic_util_event_handler_BasicEventHandler.BasicEventHandler, "process") && __traits(getOverloads, org_allbinary_logic_util_event_handler_BasicEventHandler.BasicEventHandler, "process").length > 0) alias process = org_allbinary_logic_util_event_handler_BasicEventHandler.BasicEventHandler.process;
    

    this()
    {
    }
    

    static InputMappingEventHandler getInstance()
    {
        return InputMappingEventHandler.gameKeyEventHandler;
    }
    

    override void process(AllBinaryEventObject eventObject, EventListenerInterface eventListenerInterface)
    {
        InputMappingEventListenerInterface inputMappingEventListenerInterface = jcast!(InputMappingEventListenerInterface)(eventListenerInterface);
        inputMappingEventListenerInterface.onInputMappingEvent(jcast!(InputMappingEvent)(eventObject));
    }
}

