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
module org_allbinary_input_motion_gesture_observer_MotionGestureReceiveInterfaceFactory;

import jall;
static import org_allbinary_input_motion_gesture_configuration_MotionGestureConfiguration;
static import org_allbinary_input_motion_gesture_configuration_MotionGestureConfigurationFactory;
static import org_allbinary_input_motion_gesture_observer_ResolveCompleteMotionGestureListener;
static import org_allbinary_input_motion_gesture_observer_NullCompleteMotionGestureReceiver;
static import org_allbinary_input_motion_gesture_observer_CompleteMotionGestureListenerInterface;

class MotionGestureReceiveInterfaceFactory : JObjectBase
{
    alias MotionGestureConfiguration = org_allbinary_input_motion_gesture_configuration_MotionGestureConfiguration.MotionGestureConfiguration;
    alias MotionGestureConfigurationFactory = org_allbinary_input_motion_gesture_configuration_MotionGestureConfigurationFactory.MotionGestureConfigurationFactory;
    alias ResolveCompleteMotionGestureListener = org_allbinary_input_motion_gesture_observer_ResolveCompleteMotionGestureListener.ResolveCompleteMotionGestureListener;
    alias NullCompleteMotionGestureReceiver = org_allbinary_input_motion_gesture_observer_NullCompleteMotionGestureReceiver.NullCompleteMotionGestureReceiver;
    alias CompleteMotionGestureListenerInterface = org_allbinary_input_motion_gesture_observer_CompleteMotionGestureListenerInterface.CompleteMotionGestureListenerInterface;
    

    static CompleteMotionGestureListenerInterface getInstance()
    {
        MotionGestureConfiguration configuration = MotionGestureConfigurationFactory.getInstance();
        if (!configuration.isExecutingActionsAllowed()) {
            return new NullCompleteMotionGestureReceiver();
        } else {
            return new ResolveCompleteMotionGestureListener();
        }
        return null;
    }
}

