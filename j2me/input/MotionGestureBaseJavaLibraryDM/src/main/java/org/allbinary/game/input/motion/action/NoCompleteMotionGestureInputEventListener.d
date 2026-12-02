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
module org_allbinary_game_input_motion_action_NoCompleteMotionGestureInputEventListener;

import jall;
static import org_allbinary_game_input_CompleteMotionGestureInputEvent;
static import org_allbinary_game_input_CompleteMotionGestureInputEventListener;
static import org_allbinary_logic_communication_log_ForcedLogUtil;
static import org_allbinary_logic_util_event_AllBinaryEventObject;
static import org_allbinary_logic_util_event_EventStrings;

class NoCompleteMotionGestureInputEventListener : org_allbinary_game_input_CompleteMotionGestureInputEventListener.CompleteMotionGestureInputEventListener
{
    alias CompleteMotionGestureInputEvent = org_allbinary_game_input_CompleteMotionGestureInputEvent.CompleteMotionGestureInputEvent;
    alias CompleteMotionGestureInputEventListener = org_allbinary_game_input_CompleteMotionGestureInputEventListener.CompleteMotionGestureInputEventListener;
    alias ForcedLogUtil = org_allbinary_logic_communication_log_ForcedLogUtil.ForcedLogUtil;
    alias AllBinaryEventObject = org_allbinary_logic_util_event_AllBinaryEventObject.AllBinaryEventObject;
    alias EventStrings = org_allbinary_logic_util_event_EventStrings.EventStrings;
    private static __gshared NoCompleteMotionGestureInputEventListener jcell_instance;
    private static ref NoCompleteMotionGestureInputEventListener instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new NoCompleteMotionGestureInputEventListener();
}
    static if (__traits(hasMember, org_allbinary_game_input_CompleteMotionGestureInputEventListener.CompleteMotionGestureInputEventListener, "onEvent") && __traits(getOverloads, org_allbinary_game_input_CompleteMotionGestureInputEventListener.CompleteMotionGestureInputEventListener, "onEvent").length > 0) alias onEvent = org_allbinary_game_input_CompleteMotionGestureInputEventListener.CompleteMotionGestureInputEventListener.onEvent;
    static if (__traits(hasMember, org_allbinary_game_input_CompleteMotionGestureInputEventListener.CompleteMotionGestureInputEventListener, "onCompleteMotionGestureInputEvent") && __traits(getOverloads, org_allbinary_game_input_CompleteMotionGestureInputEventListener.CompleteMotionGestureInputEventListener, "onCompleteMotionGestureInputEvent").length > 0) alias onCompleteMotionGestureInputEvent = org_allbinary_game_input_CompleteMotionGestureInputEventListener.CompleteMotionGestureInputEventListener.onCompleteMotionGestureInputEvent;
    

    this()
    {
    }
    

    override void onEvent(AllBinaryEventObject eventObject)
    {
        ForcedLogUtil.log(EventStrings.getInstance().PERFORMANCE_MESSAGE, this);
    }
    

    override void onCompleteMotionGestureInputEvent(CompleteMotionGestureInputEvent completeMotionGestureInputEvent)
    {
    }
    

    static NoCompleteMotionGestureInputEventListener getInstance()
    {
        return NoCompleteMotionGestureInputEventListener.instance;
    }
}

