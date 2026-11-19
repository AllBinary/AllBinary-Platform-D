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
module org_allbinary_input_motion_gesture_observer_MotionGestureEvent;

import jall;
static import org_allbinary_graphics_GPoint;
static import org_allbinary_graphics_PointFactory;
static import org_allbinary_input_motion_gesture_MotionGestureInput;
static import org_allbinary_input_motion_gesture_TouchMotionGestureFactory;
static import org_allbinary_TsUtil;
static import org_allbinary_logic_string_StringMaker;
static import org_allbinary_logic_string_StringUtil;
static import org_allbinary_logic_util_event_AllBinaryEventObject;
static import org_allbinary_string_CommonLabels;

class MotionGestureEvent : org_allbinary_logic_util_event_AllBinaryEventObject.AllBinaryEventObject
{
    alias GPoint = org_allbinary_graphics_GPoint.GPoint;
    alias PointFactory = org_allbinary_graphics_PointFactory.PointFactory;
    alias MotionGestureInput = org_allbinary_input_motion_gesture_MotionGestureInput.MotionGestureInput;
    alias TouchMotionGestureFactory = org_allbinary_input_motion_gesture_TouchMotionGestureFactory.TouchMotionGestureFactory;
    alias TsUtil = org_allbinary_TsUtil.TsUtil;
    alias StringMaker = org_allbinary_logic_string_StringMaker.StringMaker;
    alias StringUtil = org_allbinary_logic_string_StringUtil.StringUtil;
    alias AllBinaryEventObject = org_allbinary_logic_util_event_AllBinaryEventObject.AllBinaryEventObject;
    alias CommonLabels = org_allbinary_string_CommonLabels.CommonLabels;
    private MotionGestureInput motionGesture;
    private int id;
    private GPoint previousPoint;
    private GPoint currentPoint;
    private CommonLabels commonLabels;
    enum string PREVIOUS = " Previous: ";
    enum string HASHCODE = " hashcode: ";

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_MotionGestureEvent()
{
    this.motionGesture = TouchMotionGestureFactory.getInstance().NO_MOTION;
    this.previousPoint = PointFactory.getInstance().ZERO_ZERO;
    this.currentPoint = PointFactory.getInstance().ZERO_ZERO;
    this.commonLabels = CommonLabels.getInstance();
}
    

    this(JObject source, int id, MotionGestureInput motionGesture)
    {
        super(source);
        this.jfields_MotionGestureEvent();
        this.id = id;
        this.setMotionGesture(motionGesture);
    }
    

    MotionGestureInput getMotionGesture()
    {
        return this.motionGesture;
    }
    

    void setMotionGesture(MotionGestureInput motionGesture)
    {
        this.motionGesture = motionGesture;
    }
    

    GPoint getPreviousPoint()
    {
        return this.previousPoint;
    }
    

    void setPreviousPoint(GPoint previousPoint)
    {
        this.previousPoint = previousPoint;
    }
    

    GPoint getCurrentPoint()
    {
        return this.currentPoint;
    }
    

    void setCurrentPoint(GPoint currentPoint)
    {
        this.currentPoint = currentPoint;
    }
    

    override string toString()
    {
        StringMaker stringBuffer = new StringMaker();
        StringUtil stringUtil = StringUtil.getInstance();
        stringBuffer.append(stringUtil.toString(this.motionGesture));
        stringBuffer.append(this.commonLabels.CURRENT);
        stringBuffer.append(stringUtil.toString(this.currentPoint));
        stringBuffer.append(MotionGestureEvent.PREVIOUS);
        stringBuffer.append(stringUtil.toString(this.previousPoint));
        stringBuffer.append(MotionGestureEvent.HASHCODE);
        stringBuffer.appendint(TsUtil.getInstance().hashCode(this));
        return jstr(stringBuffer);
    }
    

    int getId()
    {
        return this.id;
    }
}

