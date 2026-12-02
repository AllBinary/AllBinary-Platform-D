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
module org_allbinary_input_motion_gesture_observer_ScrolledMotionGesturesHandler;

import jall;
static import org_allbinary_logic_util_event_AllBinaryEventObject;
static import org_allbinary_logic_util_event_EventListenerInterface;
static import org_allbinary_logic_util_event_handler_BasicEventHandler;
static import org_allbinary_input_motion_gesture_observer_BaseMotionGestureEventListener;
static import org_allbinary_input_motion_gesture_observer_MotionGestureEvent;

class ScrolledMotionGesturesHandler : org_allbinary_logic_util_event_handler_BasicEventHandler.BasicEventHandler
{
    alias AllBinaryEventObject = org_allbinary_logic_util_event_AllBinaryEventObject.AllBinaryEventObject;
    alias EventListenerInterface = org_allbinary_logic_util_event_EventListenerInterface.EventListenerInterface;
    alias BasicEventHandler = org_allbinary_logic_util_event_handler_BasicEventHandler.BasicEventHandler;
    alias BaseMotionGestureEventListener = org_allbinary_input_motion_gesture_observer_BaseMotionGestureEventListener.BaseMotionGestureEventListener;
    alias MotionGestureEvent = org_allbinary_input_motion_gesture_observer_MotionGestureEvent.MotionGestureEvent;
    private static __gshared ScrolledMotionGesturesHandler jcell_SINGLETON;
    private static ref ScrolledMotionGesturesHandler SINGLETON() { jclinit(); return jcell_SINGLETON; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_SINGLETON = new ScrolledMotionGesturesHandler();
}
    static if (__traits(hasMember, org_allbinary_logic_util_event_handler_BasicEventHandler.BasicEventHandler, "process") && __traits(getOverloads, org_allbinary_logic_util_event_handler_BasicEventHandler.BasicEventHandler, "process").length > 0) alias process = org_allbinary_logic_util_event_handler_BasicEventHandler.BasicEventHandler.process;
    

    static ScrolledMotionGesturesHandler getInstance()
    {
        return ScrolledMotionGesturesHandler.SINGLETON;
    }
    

    this()
    {
    }
    

    override void process(AllBinaryEventObject eventObject, EventListenerInterface eventListenerInterface)
    {
        BaseMotionGestureEventListener baseMotionGestureEventListener = jcast!(BaseMotionGestureEventListener)(eventListenerInterface);
        baseMotionGestureEventListener.onScrolledMotionGestureEvent(jcast!(MotionGestureEvent)(eventObject));
    }
}

