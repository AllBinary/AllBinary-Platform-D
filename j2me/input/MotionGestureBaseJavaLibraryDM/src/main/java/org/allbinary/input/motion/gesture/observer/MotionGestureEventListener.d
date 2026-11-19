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
module org_allbinary_input_motion_gesture_observer_MotionGestureEventListener;

import jall;
static import org_allbinary_input_motion_gesture_observer_BaseMotionGestureEventListener;
static import org_allbinary_input_motion_gesture_observer_MotionGestureEvent;

interface MotionGestureEventListener : JObject, org_allbinary_input_motion_gesture_observer_BaseMotionGestureEventListener.BaseMotionGestureEventListener
{
    alias BaseMotionGestureEventListener = org_allbinary_input_motion_gesture_observer_BaseMotionGestureEventListener.BaseMotionGestureEventListener;
    alias MotionGestureEvent = org_allbinary_input_motion_gesture_observer_MotionGestureEvent.MotionGestureEvent;
    void onPressedMotionGestureEvent(MotionGestureEvent ev);
    void onUpMotionGestureEvent(MotionGestureEvent ev);
    void onDownMotionGestureEvent(MotionGestureEvent ev);
    void onLeftMotionGestureEvent(MotionGestureEvent ev);
    void onRightMotionGestureEvent(MotionGestureEvent ev);
    void onDiagonalDownRightMotionGestureEvent(MotionGestureEvent ev);
    void onDiagonalDownLeftMotionGestureEvent(MotionGestureEvent ev);
    void onDiagonalUpRightMotionGestureEvent(MotionGestureEvent ev);
    void onDiagonalUpLeftMotionGestureEvent(MotionGestureEvent ev);
    void released(MotionGestureEvent ev);
}

