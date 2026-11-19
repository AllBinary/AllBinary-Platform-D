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
module org_allbinary_game_input_CompleteMotionGestureInputEvent;

import jall;
static import org_allbinary_input_motion_gesture_MotionGestureInput;
static import org_allbinary_input_motion_gesture_TouchMotionGestureFactory;
static import org_allbinary_logic_communication_log_LogUtil;
static import org_allbinary_logic_string_StringUtil;
static import org_allbinary_logic_util_event_AllBinaryEventObject;
static import org_allbinary_string_CommonStrings;
static import org_allbinary_game_input_CompleteMotionGestureInputInterface;

class CompleteMotionGestureInputEvent : org_allbinary_logic_util_event_AllBinaryEventObject.AllBinaryEventObject, org_allbinary_game_input_CompleteMotionGestureInputInterface.CompleteMotionGestureInputInterface
{
    alias MotionGestureInput = org_allbinary_input_motion_gesture_MotionGestureInput.MotionGestureInput;
    alias TouchMotionGestureFactory = org_allbinary_input_motion_gesture_TouchMotionGestureFactory.TouchMotionGestureFactory;
    alias LogUtil = org_allbinary_logic_communication_log_LogUtil.LogUtil;
    alias StringUtil = org_allbinary_logic_string_StringUtil.StringUtil;
    alias AllBinaryEventObject = org_allbinary_logic_util_event_AllBinaryEventObject.AllBinaryEventObject;
    alias CommonStrings = org_allbinary_string_CommonStrings.CommonStrings;
    alias CompleteMotionGestureInputInterface = org_allbinary_game_input_CompleteMotionGestureInputInterface.CompleteMotionGestureInputInterface;
    LogUtil logUtil;
    private string name;
    private MotionGestureInput motionGestureInput;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_CompleteMotionGestureInputEvent()
{
    this.logUtil = LogUtil.getInstance();
    this.name = StringUtil.getInstance().EMPTY_STRING;
    this.motionGestureInput = TouchMotionGestureFactory.getInstance().NO_MOTION;
}
    

    this(string name, MotionGestureInput motionGestureInput)
    {
        super(motionGestureInput);
        this.jfields_CompleteMotionGestureInputEvent();
        this.setName(name);
        try {
            this.setMotionGestureInput(motionGestureInput);
        } catch (JException e) {
            CommonStrings commonStrings = CommonStrings.getInstance();
            this.logUtil.put(commonStrings.EXCEPTION, this, "InputToGameKeyEventAction", e);
        }
    }
    

    void setName(string name)
    {
        this.name = name;
    }
    

    string getName()
    {
        return this.name;
    }
    

    void setMotionGestureInput(MotionGestureInput motionGestureInput)
    {
        this.motionGestureInput = motionGestureInput;
    }
    

    MotionGestureInput getMotionGestureInput()
    {
        return this.motionGestureInput;
    }
}

