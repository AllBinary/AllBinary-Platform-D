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
module org_allbinary_input_motion_gesture_observer_GameMotionGestureListener;

import jall;
static import org_allbinary_input_motion_gesture_MotionGestureInput;
static import org_allbinary_input_motion_gesture_TouchMotionGestureFactory;
static import org_allbinary_logic_communication_log_ForcedLogUtil;
static import org_allbinary_logic_communication_log_LogUtil;
static import org_allbinary_logic_string_StringMaker;
static import org_allbinary_logic_string_StringUtil;
static import org_allbinary_logic_util_event_AllBinaryEventObject;
static import org_allbinary_string_CommonStrings;
static import org_allbinary_util_BasicArrayList;
static import org_allbinary_util_BasicArrayListD;
static import org_allbinary_input_motion_gesture_observer_MotionGestureEventListener;
static import org_allbinary_input_motion_gesture_observer_CompleteMotionGestureListenerInterface;
static import org_allbinary_input_motion_gesture_observer_MotionGestureEvent;

class GameMotionGestureListener : JObjectBase, org_allbinary_input_motion_gesture_observer_MotionGestureEventListener.MotionGestureEventListener
{
    alias MotionGestureInput = org_allbinary_input_motion_gesture_MotionGestureInput.MotionGestureInput;
    alias TouchMotionGestureFactory = org_allbinary_input_motion_gesture_TouchMotionGestureFactory.TouchMotionGestureFactory;
    alias ForcedLogUtil = org_allbinary_logic_communication_log_ForcedLogUtil.ForcedLogUtil;
    alias LogUtil = org_allbinary_logic_communication_log_LogUtil.LogUtil;
    alias StringMaker = org_allbinary_logic_string_StringMaker.StringMaker;
    alias StringUtil = org_allbinary_logic_string_StringUtil.StringUtil;
    alias AllBinaryEventObject = org_allbinary_logic_util_event_AllBinaryEventObject.AllBinaryEventObject;
    alias CommonStrings = org_allbinary_string_CommonStrings.CommonStrings;
    alias BasicArrayList = org_allbinary_util_BasicArrayList.BasicArrayList;
    alias BasicArrayListD = org_allbinary_util_BasicArrayListD.BasicArrayListD;
    alias MotionGestureEventListener = org_allbinary_input_motion_gesture_observer_MotionGestureEventListener.MotionGestureEventListener;
    alias CompleteMotionGestureListenerInterface = org_allbinary_input_motion_gesture_observer_CompleteMotionGestureListenerInterface.CompleteMotionGestureListenerInterface;
    alias MotionGestureEvent = org_allbinary_input_motion_gesture_observer_MotionGestureEvent.MotionGestureEvent;
    LogUtil logUtil;
    private CommonStrings commonStrings;
    private BasicArrayList motionGestureCollection;
    private BasicArrayList touchGestureCollection;
    private CompleteMotionGestureListenerInterface signed;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_GameMotionGestureListener()
{
    this.logUtil = LogUtil.getInstance();
    this.commonStrings = CommonStrings.getInstance();
    this.motionGestureCollection = new BasicArrayListD();
    this.touchGestureCollection = new BasicArrayListD();
}
    

    this(CompleteMotionGestureListenerInterface signed)
    {
        this.jfields_GameMotionGestureListener();
        this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.CONSTRUCTOR);
        this.signed = signed;
    }
    

    void onEvent(AllBinaryEventObject eventObject)
    {
        ForcedLogUtil.log(this.commonStrings.NOT_IMPLEMENTED, this);
    }
    

    void onUpMotionGestureEvent(MotionGestureEvent ev)
    {
        this.onMotionGestureEvent(ev);
    }
    

    void onDownMotionGestureEvent(MotionGestureEvent ev)
    {
        this.onMotionGestureEvent(ev);
    }
    

    void onLeftMotionGestureEvent(MotionGestureEvent ev)
    {
        this.onMotionGestureEvent(ev);
    }
    

    void onRightMotionGestureEvent(MotionGestureEvent ev)
    {
        this.onMotionGestureEvent(ev);
    }
    

    void onDiagonalDownRightMotionGestureEvent(MotionGestureEvent ev)
    {
        this.onMotionGestureEvent(ev);
    }
    

    void onDiagonalDownLeftMotionGestureEvent(MotionGestureEvent ev)
    {
        this.onMotionGestureEvent(ev);
    }
    

    void onDiagonalUpRightMotionGestureEvent(MotionGestureEvent ev)
    {
        this.onMotionGestureEvent(ev);
    }
    

    void onDiagonalUpLeftMotionGestureEvent(MotionGestureEvent ev)
    {
        this.onMotionGestureEvent(ev);
    }
    

    void onPressedMotionGestureEvent(MotionGestureEvent ev)
    {
        this.touchGestureCollection.add(ev.getMotionGesture());
    }
    

    void released(MotionGestureEvent ev)
    {
        try {
            this.touchGestureCollection.add(ev.getMotionGesture());
            this.signed.onMotionGestureCompleted(this.touchGestureCollection);
            this.touchGestureCollection.clear();
        } catch (JException e) {
            StringMaker stringBuffer = new StringMaker();
            stringBuffer.append(this.commonStrings.EXCEPTION_LABEL);
            stringBuffer.append(StringUtil.getInstance().toString(ev.getMotionGesture()));
            this.logUtil.put(jstr(stringBuffer), this, "release", e);
        }
    }
    

    void onScrolledMotionGestureEvent(MotionGestureEvent motionGestureEvent)
    {
    }
    

    void onMotionGestureEvent(MotionGestureEvent ev)
    {
        try {
            MotionGestureInput motionGestureInput = ev.getMotionGesture();
            if (motionGestureInput is TouchMotionGestureFactory.getInstance().PRESSED) {
                this.onPressedMotionGestureEvent(ev);
            } else if (motionGestureInput is TouchMotionGestureFactory.getInstance().RELEASED) {
                this.released(ev);
            } else {
                this.motionGestureCollection.add(motionGestureInput);
                this.signed.onMotionGestureCompleted(this.motionGestureCollection);
                this.motionGestureCollection.clear();
                this.touchGestureCollection.clear();
            }
        } catch (JException e) {
            StringMaker stringBuffer = new StringMaker();
            stringBuffer.append(this.commonStrings.EXCEPTION_LABEL);
            stringBuffer.append(StringUtil.getInstance().toString(ev.getMotionGesture()));
            this.logUtil.put(jstr(stringBuffer), this, "onMotionGestureEvent", e);
        }
    }
}

