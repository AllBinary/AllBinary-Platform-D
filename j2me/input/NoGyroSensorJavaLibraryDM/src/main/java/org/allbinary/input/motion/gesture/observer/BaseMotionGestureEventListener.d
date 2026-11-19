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
module org_allbinary_input_motion_gesture_observer_BaseMotionGestureEventListener;

import jall;
static import org_allbinary_logic_util_event_EventListenerInterface;
static import org_allbinary_input_motion_gesture_observer_MotionGestureEvent;

interface BaseMotionGestureEventListener : JObject, org_allbinary_logic_util_event_EventListenerInterface.EventListenerInterface
{
    alias EventListenerInterface = org_allbinary_logic_util_event_EventListenerInterface.EventListenerInterface;
    alias MotionGestureEvent = org_allbinary_input_motion_gesture_observer_MotionGestureEvent.MotionGestureEvent;
    void onMotionGestureEvent(MotionGestureEvent motionGestureEvent);
    void onScrolledMotionGestureEvent(MotionGestureEvent motionGestureEvent);
}

