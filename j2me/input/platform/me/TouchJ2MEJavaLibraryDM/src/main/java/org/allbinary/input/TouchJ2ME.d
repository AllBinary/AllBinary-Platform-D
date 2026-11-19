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
module org_allbinary_input_TouchJ2ME;

import jall;
static import org_allbinary_input_motion_AllMotionRecognizer;
static import org_allbinary_input_motion_gesture_observer_BasicMotionGesturesHandler;
static import org_allbinary_input_motion_gesture_observer_GameMotionGestureListener;
static import org_allbinary_input_motion_gesture_observer_MotionGestureReceiveInterfaceFactory;
static import org_allbinary_logic_communication_log_LogUtil;
static import org_allbinary_string_CommonStrings;

//TouchJ2ME
class TouchJ2ME : JObjectBase
{
    alias AllMotionRecognizer = org_allbinary_input_motion_AllMotionRecognizer.AllMotionRecognizer;
    alias BasicMotionGesturesHandler = org_allbinary_input_motion_gesture_observer_BasicMotionGesturesHandler.BasicMotionGesturesHandler;
    alias GameMotionGestureListener = org_allbinary_input_motion_gesture_observer_GameMotionGestureListener.GameMotionGestureListener;
    alias MotionGestureReceiveInterfaceFactory = org_allbinary_input_motion_gesture_observer_MotionGestureReceiveInterfaceFactory.MotionGestureReceiveInterfaceFactory;
    alias LogUtil = org_allbinary_logic_communication_log_LogUtil.LogUtil;
    alias CommonStrings = org_allbinary_string_CommonStrings.CommonStrings;
    LogUtil logUtil;
    private int DEVICE_ID = 0;
    private AllMotionRecognizer motionRecognizer;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_TouchJ2ME()
{
    this.logUtil = LogUtil.getInstance();
    this.motionRecognizer = new AllMotionRecognizer();
}
    

    this()
    {
        this.jfields_TouchJ2ME();
        BasicMotionGesturesHandler motionGesturesHandler = this.motionRecognizer.getMotionGestureRecognizer().getMotionGesturesHandler();
        motionGesturesHandler.addListenerInterface(new GameMotionGestureListener(MotionGestureReceiveInterfaceFactory.getInstance()));
    }
    

    void pointerDragged(int x, int y)
    {
        try {
            this.motionRecognizer.processDraggedMotionEvent(x, y, DEVICE_ID, 0);
        } catch (JException e) {
            CommonStrings commonStrings = CommonStrings.getInstance();
            this.logUtil.put(commonStrings.EXCEPTION, this, "pointerDragged", e);
        }
    }
    

    void pointerPressed(int x, int y)
    {
        try {
            this.motionRecognizer.processStartMotionEvent(x, y, DEVICE_ID, 0);
        } catch (JException e) {
            CommonStrings commonStrings = CommonStrings.getInstance();
            this.logUtil.put(commonStrings.EXCEPTION, this, "pointerPressed", e);
        }
    }
    

    void pointerReleased(int x, int y)
    {
        try {
            this.motionRecognizer.processEndMotionEvent(x, y, DEVICE_ID, 0);
        } catch (JException e) {
            CommonStrings commonStrings = CommonStrings.getInstance();
            this.logUtil.put(commonStrings.EXCEPTION, this, "pointerReleased", e);
        }
    }
}

