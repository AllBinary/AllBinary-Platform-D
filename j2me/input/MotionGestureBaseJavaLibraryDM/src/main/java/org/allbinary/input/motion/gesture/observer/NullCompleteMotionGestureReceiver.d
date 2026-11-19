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
module org_allbinary_input_motion_gesture_observer_NullCompleteMotionGestureReceiver;

import jall;
static import org_allbinary_logic_communication_log_LogUtil;
static import org_allbinary_string_CommonStrings;
static import org_allbinary_util_BasicArrayList;
static import org_allbinary_input_motion_gesture_observer_CompleteMotionGestureListenerInterface;

class NullCompleteMotionGestureReceiver : JObjectBase, org_allbinary_input_motion_gesture_observer_CompleteMotionGestureListenerInterface.CompleteMotionGestureListenerInterface
{
    alias LogUtil = org_allbinary_logic_communication_log_LogUtil.LogUtil;
    alias CommonStrings = org_allbinary_string_CommonStrings.CommonStrings;
    alias BasicArrayList = org_allbinary_util_BasicArrayList.BasicArrayList;
    alias CompleteMotionGestureListenerInterface = org_allbinary_input_motion_gesture_observer_CompleteMotionGestureListenerInterface.CompleteMotionGestureListenerInterface;
    LogUtil logUtil;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_NullCompleteMotionGestureReceiver()
{
    this.logUtil = LogUtil.getInstance();
}
    

    this()
    {
        this.jfields_NullCompleteMotionGestureReceiver();
        CommonStrings commonStrings = CommonStrings.getInstance();
        this.logUtil.putF("Null Gesture Reciever", this, commonStrings.CONSTRUCTOR);
    }
    

    void onMotionGestureCompleted(BasicArrayList list)
    {
    }
}

