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
module org_allbinary_input_motion_CompleteMotionGestureInputToGameMotionGestureInput;

import jall;
static import org_allbinary_input_motion_gesture_TouchMotionGestureFactory;
static import org_allbinary_input_motion_gesture_configuration_MotionGestureConfiguration;
static import org_allbinary_input_motion_gesture_configuration_MotionGestureConfigurationFactory;
static import org_allbinary_input_motion_touch_action_DiagonalDownLeftTouchInputToGameKeyEventAction;
static import org_allbinary_input_motion_touch_action_DiagonalDownRightTouchInputToGameKeyEventAction;
static import org_allbinary_input_motion_touch_action_DiagonalUpLeftTouchInputToGameKeyEventAction;
static import org_allbinary_input_motion_touch_action_DiagonalUpRightTouchInputToGameKeyEventAction;
static import org_allbinary_input_motion_touch_action_DownTouchInputToGameKeyEventAction;
static import org_allbinary_input_motion_touch_action_LeftTouchInputToGameKeyEventAction;
static import org_allbinary_input_motion_touch_action_ReleaseTouchInputToGameKeyEventAction;
static import org_allbinary_input_motion_touch_action_RightTouchInputToGameKeyEventAction;
static import org_allbinary_input_motion_touch_action_UpTouchInputToGameKeyEventAction;
static import org_allbinary_logic_communication_log_LogUtil;
static import org_allbinary_logic_communication_log_PreLogUtil;
static import org_allbinary_string_CommonStrings;
static import org_allbinary_util_BasicArrayList;
static import org_allbinary_util_BasicArrayListD;

class CompleteMotionGestureInputToGameMotionGestureInput : JObjectBase
{
    alias TouchMotionGestureFactory = org_allbinary_input_motion_gesture_TouchMotionGestureFactory.TouchMotionGestureFactory;
    alias MotionGestureConfiguration = org_allbinary_input_motion_gesture_configuration_MotionGestureConfiguration.MotionGestureConfiguration;
    alias MotionGestureConfigurationFactory = org_allbinary_input_motion_gesture_configuration_MotionGestureConfigurationFactory.MotionGestureConfigurationFactory;
    alias DiagonalDownLeftTouchInputToGameKeyEventAction = org_allbinary_input_motion_touch_action_DiagonalDownLeftTouchInputToGameKeyEventAction.DiagonalDownLeftTouchInputToGameKeyEventAction;
    alias DiagonalDownRightTouchInputToGameKeyEventAction = org_allbinary_input_motion_touch_action_DiagonalDownRightTouchInputToGameKeyEventAction.DiagonalDownRightTouchInputToGameKeyEventAction;
    alias DiagonalUpLeftTouchInputToGameKeyEventAction = org_allbinary_input_motion_touch_action_DiagonalUpLeftTouchInputToGameKeyEventAction.DiagonalUpLeftTouchInputToGameKeyEventAction;
    alias DiagonalUpRightTouchInputToGameKeyEventAction = org_allbinary_input_motion_touch_action_DiagonalUpRightTouchInputToGameKeyEventAction.DiagonalUpRightTouchInputToGameKeyEventAction;
    alias DownTouchInputToGameKeyEventAction = org_allbinary_input_motion_touch_action_DownTouchInputToGameKeyEventAction.DownTouchInputToGameKeyEventAction;
    alias LeftTouchInputToGameKeyEventAction = org_allbinary_input_motion_touch_action_LeftTouchInputToGameKeyEventAction.LeftTouchInputToGameKeyEventAction;
    alias ReleaseTouchInputToGameKeyEventAction = org_allbinary_input_motion_touch_action_ReleaseTouchInputToGameKeyEventAction.ReleaseTouchInputToGameKeyEventAction;
    alias RightTouchInputToGameKeyEventAction = org_allbinary_input_motion_touch_action_RightTouchInputToGameKeyEventAction.RightTouchInputToGameKeyEventAction;
    alias UpTouchInputToGameKeyEventAction = org_allbinary_input_motion_touch_action_UpTouchInputToGameKeyEventAction.UpTouchInputToGameKeyEventAction;
    alias LogUtil = org_allbinary_logic_communication_log_LogUtil.LogUtil;
    alias PreLogUtil = org_allbinary_logic_communication_log_PreLogUtil.PreLogUtil;
    alias CommonStrings = org_allbinary_string_CommonStrings.CommonStrings;
    alias BasicArrayList = org_allbinary_util_BasicArrayList.BasicArrayList;
    alias BasicArrayListD = org_allbinary_util_BasicArrayListD.BasicArrayListD;
    LogUtil logUtil;
    private static __gshared CompleteMotionGestureInputToGameMotionGestureInput jcell_instance;
    private static ref CompleteMotionGestureInputToGameMotionGestureInput instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new CompleteMotionGestureInputToGameMotionGestureInput();
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_CompleteMotionGestureInputToGameMotionGestureInput()
{
    this.logUtil = LogUtil.getInstance();
}

this()
{
    this.jfields_CompleteMotionGestureInputToGameMotionGestureInput();
}
    

    static CompleteMotionGestureInputToGameMotionGestureInput getInstance()
    {
        return CompleteMotionGestureInputToGameMotionGestureInput.instance;
    }
    

    void init_()
    {
        CommonStrings commonStrings = CommonStrings.getInstance();
        try {
            PreLogUtil.put("Compound Motion Gestures", this, commonStrings.INIT);
            MotionGestureConfiguration motionGestureConfiguration = MotionGestureConfigurationFactory.getInstance();
            TouchMotionGestureFactory touchMotionGestureFactory = TouchMotionGestureFactory.getInstance();
            BasicArrayList list = new BasicArrayListD();
            list.add(touchMotionGestureFactory.DIAGONAL_DOWN_LEFT);
            motionGestureConfiguration.addMotionGestureAction(list, DiagonalDownLeftTouchInputToGameKeyEventAction.getInstance());
            list = new BasicArrayListD();
            list.add(touchMotionGestureFactory.DIAGONAL_DOWN_RIGHT);
            motionGestureConfiguration.addMotionGestureAction(list, DiagonalDownRightTouchInputToGameKeyEventAction.getInstance());
            list = new BasicArrayListD();
            list.add(touchMotionGestureFactory.DIAGONAL_UP_LEFT);
            motionGestureConfiguration.addMotionGestureAction(list, DiagonalUpLeftTouchInputToGameKeyEventAction.getInstance());
            list = new BasicArrayListD();
            list.add(touchMotionGestureFactory.DIAGONAL_UP_RIGHT);
            motionGestureConfiguration.addMotionGestureAction(list, DiagonalUpRightTouchInputToGameKeyEventAction.getInstance());
            list = new BasicArrayListD();
            list.add(touchMotionGestureFactory.LEFT);
            motionGestureConfiguration.addMotionGestureAction(list, LeftTouchInputToGameKeyEventAction.getInstance());
            list = new BasicArrayListD();
            list.add(touchMotionGestureFactory.RIGHT);
            motionGestureConfiguration.addMotionGestureAction(list, RightTouchInputToGameKeyEventAction.getInstance());
            list = new BasicArrayListD();
            list.add(touchMotionGestureFactory.DOWN);
            motionGestureConfiguration.addMotionGestureAction(list, DownTouchInputToGameKeyEventAction.getInstance());
            list = new BasicArrayListD();
            list.add(touchMotionGestureFactory.UP);
            motionGestureConfiguration.addMotionGestureAction(list, UpTouchInputToGameKeyEventAction.getInstance());
            list = new BasicArrayListD();
            list.add(touchMotionGestureFactory.RELEASED);
            motionGestureConfiguration.addMotionGestureAction(list, ReleaseTouchInputToGameKeyEventAction.getInstance());
        } catch (JException e) {
            this.logUtil.put(commonStrings.EXCEPTION, this, commonStrings.INIT, e);
        }
    }
}

