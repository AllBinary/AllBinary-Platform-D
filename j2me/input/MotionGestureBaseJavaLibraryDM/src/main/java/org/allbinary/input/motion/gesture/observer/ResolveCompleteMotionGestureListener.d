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
module org_allbinary_input_motion_gesture_observer_ResolveCompleteMotionGestureListener;

import jall;
static import org_allbinary_game_input_CompleteMotionGestureInputEventHandler;
static import org_allbinary_game_input_motion_action_GameKeyCompleteMotionGestureInputEvent;
static import org_allbinary_game_input_motion_action_GameKeyFromMotionGestureEventListener;
static import org_allbinary_input_motion_gesture_MotionGestureToMotionGestureActionAssociation;
static import org_allbinary_input_motion_gesture_configuration_MotionGestureConfiguration;
static import org_allbinary_input_motion_gesture_configuration_MotionGestureConfigurationFactory;
static import org_allbinary_logic_communication_log_LogUtil;
static import org_allbinary_string_CommonStrings;
static import org_allbinary_util_BasicArrayList;
static import org_allbinary_input_motion_gesture_observer_CompleteMotionGestureListenerInterface;

class ResolveCompleteMotionGestureListener : JObjectBase, org_allbinary_input_motion_gesture_observer_CompleteMotionGestureListenerInterface.CompleteMotionGestureListenerInterface
{
    alias CompleteMotionGestureInputEventHandler = org_allbinary_game_input_CompleteMotionGestureInputEventHandler.CompleteMotionGestureInputEventHandler;
    alias GameKeyCompleteMotionGestureInputEvent = org_allbinary_game_input_motion_action_GameKeyCompleteMotionGestureInputEvent.GameKeyCompleteMotionGestureInputEvent;
    alias GameKeyFromMotionGestureEventListener = org_allbinary_game_input_motion_action_GameKeyFromMotionGestureEventListener.GameKeyFromMotionGestureEventListener;
    alias MotionGestureToMotionGestureActionAssociation = org_allbinary_input_motion_gesture_MotionGestureToMotionGestureActionAssociation.MotionGestureToMotionGestureActionAssociation;
    alias MotionGestureConfiguration = org_allbinary_input_motion_gesture_configuration_MotionGestureConfiguration.MotionGestureConfiguration;
    alias MotionGestureConfigurationFactory = org_allbinary_input_motion_gesture_configuration_MotionGestureConfigurationFactory.MotionGestureConfigurationFactory;
    alias LogUtil = org_allbinary_logic_communication_log_LogUtil.LogUtil;
    alias CommonStrings = org_allbinary_string_CommonStrings.CommonStrings;
    alias BasicArrayList = org_allbinary_util_BasicArrayList.BasicArrayList;
    alias CompleteMotionGestureListenerInterface = org_allbinary_input_motion_gesture_observer_CompleteMotionGestureListenerInterface.CompleteMotionGestureListenerInterface;
    LogUtil logUtil;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_ResolveCompleteMotionGestureListener()
{
    this.logUtil = LogUtil.getInstance();
}
    

    this()
    {
        this.jfields_ResolveCompleteMotionGestureListener();
        CommonStrings commonStrings = CommonStrings.getInstance();
        this.logUtil.putF("MotionGesture to CompleteMotionGesture Reciever", this, commonStrings.CONSTRUCTOR);
        CompleteMotionGestureInputEventHandler.getInstance().addListener(new GameKeyFromMotionGestureEventListener());
    }
    

    void onMotionGestureCompleted(BasicArrayList list)
    {
        MotionGestureConfiguration configuration = MotionGestureConfigurationFactory.getInstance();
        BasicArrayList commandActionsList = configuration.getAssociateCommandActionsList();
        int size = commandActionsList.size();
        for (int index = size - 1; index >= 0; index--) {
            MotionGestureToMotionGestureActionAssociation association = jcast!(MotionGestureToMotionGestureActionAssociation)(commandActionsList.objectArray[index]);
            if (association.isMotionGestureArrayEquals(list) == true) {
                GameKeyCompleteMotionGestureInputEvent completeMotionGestureInputEvent = jcast!(GameKeyCompleteMotionGestureInputEvent)(association.getCommandAction());
                CompleteMotionGestureInputEventHandler.getInstance().fireEvent(completeMotionGestureInputEvent);
                break;
            }
        }
    }
}

