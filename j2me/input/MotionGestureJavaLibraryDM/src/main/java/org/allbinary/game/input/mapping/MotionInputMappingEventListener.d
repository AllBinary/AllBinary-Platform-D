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
module org_allbinary_game_input_mapping_MotionInputMappingEventListener;

import jall;
static import org_allbinary_game_input_mapping_event_InputMappingEvent;
static import org_allbinary_game_input_mapping_event_InputMappingEventListenerInterface;
static import org_allbinary_game_input_motion_action_GameKeyCompleteMotionGestureInputEventFactory;
static import org_allbinary_input_motion_button_BasicTouchInputFactory;
static import org_allbinary_logic_communication_log_ForcedLogUtil;
static import org_allbinary_logic_util_event_AllBinaryEventObject;
static import org_allbinary_logic_util_event_EventStrings;

class MotionInputMappingEventListener : JObjectBase, org_allbinary_game_input_mapping_event_InputMappingEventListenerInterface.InputMappingEventListenerInterface
{
    alias InputMappingEvent = org_allbinary_game_input_mapping_event_InputMappingEvent.InputMappingEvent;
    alias InputMappingEventListenerInterface = org_allbinary_game_input_mapping_event_InputMappingEventListenerInterface.InputMappingEventListenerInterface;
    alias GameKeyCompleteMotionGestureInputEventFactory = org_allbinary_game_input_motion_action_GameKeyCompleteMotionGestureInputEventFactory.GameKeyCompleteMotionGestureInputEventFactory;
    alias BasicTouchInputFactory = org_allbinary_input_motion_button_BasicTouchInputFactory.BasicTouchInputFactory;
    alias ForcedLogUtil = org_allbinary_logic_communication_log_ForcedLogUtil.ForcedLogUtil;
    alias AllBinaryEventObject = org_allbinary_logic_util_event_AllBinaryEventObject.AllBinaryEventObject;
    alias EventStrings = org_allbinary_logic_util_event_EventStrings.EventStrings;
    

    void onEvent(AllBinaryEventObject eventObject)
    {
        ForcedLogUtil.log(EventStrings.getInstance().PERFORMANCE_MESSAGE, this);
    }
    

    void onInputMappingEvent(InputMappingEvent inputMappingEvent)
    {
        GameKeyCompleteMotionGestureInputEventFactory.getInstance().updateAll();
        BasicTouchInputFactory.getInstance().updateAll(inputMappingEvent.getInputToGameKeyMapping());
    }
}

