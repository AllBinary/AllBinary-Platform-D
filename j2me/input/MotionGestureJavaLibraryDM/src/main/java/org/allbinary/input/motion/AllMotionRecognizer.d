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
module org_allbinary_input_motion_AllMotionRecognizer;

import jall;
static import org_allbinary_graphics_CustomGPoint;
static import org_allbinary_graphics_GPointCircularPool;
static import org_allbinary_input_motion_button_TouchButtonRecognizer;
static import org_allbinary_input_motion_gesture_MotionGestureRecognizer;
static import org_allbinary_logic_communication_log_LogUtil;
static import org_allbinary_input_motion_MotionRecognizer;

class AllMotionRecognizer : org_allbinary_input_motion_MotionRecognizer.MotionRecognizer
{
    alias CustomGPoint = org_allbinary_graphics_CustomGPoint.CustomGPoint;
    alias GPointCircularPool = org_allbinary_graphics_GPointCircularPool.GPointCircularPool;
    alias TouchButtonRecognizer = org_allbinary_input_motion_button_TouchButtonRecognizer.TouchButtonRecognizer;
    alias MotionGestureRecognizer = org_allbinary_input_motion_gesture_MotionGestureRecognizer.MotionGestureRecognizer;
    alias LogUtil = org_allbinary_logic_communication_log_LogUtil.LogUtil;
    alias MotionRecognizer = org_allbinary_input_motion_MotionRecognizer.MotionRecognizer;
    LogUtil logUtil;
    private MotionGestureRecognizer motionGestureRecognizer;
    private bool touchButtonProcessing = false;
    private TouchButtonRecognizer touchButtonRecognizer;
    private int id;
    private int lastX;
    private int lastY;
    private static __gshared int jcell_index;
    private static ref int index() { jclinit(); return jcell_index; }
    private static __gshared GPointCircularPool jcell_pointCircularPool;
    private static ref GPointCircularPool pointCircularPool() { jclinit(); return jcell_pointCircularPool; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_index = 0;
    jcell_pointCircularPool = new GPointCircularPool(40);
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_AllMotionRecognizer()
{
    this.logUtil = LogUtil.getInstance();
}
    static if (__traits(hasMember, org_allbinary_input_motion_MotionRecognizer.MotionRecognizer, "processStartMotionEvent") && __traits(getOverloads, org_allbinary_input_motion_MotionRecognizer.MotionRecognizer, "processStartMotionEvent").length > 0) alias processStartMotionEvent = org_allbinary_input_motion_MotionRecognizer.MotionRecognizer.processStartMotionEvent;
    static if (__traits(hasMember, org_allbinary_input_motion_MotionRecognizer.MotionRecognizer, "processEndMotionEvent") && __traits(getOverloads, org_allbinary_input_motion_MotionRecognizer.MotionRecognizer, "processEndMotionEvent").length > 0) alias processEndMotionEvent = org_allbinary_input_motion_MotionRecognizer.MotionRecognizer.processEndMotionEvent;
    static if (__traits(hasMember, org_allbinary_input_motion_MotionRecognizer.MotionRecognizer, "processDraggedMotionEvent") && __traits(getOverloads, org_allbinary_input_motion_MotionRecognizer.MotionRecognizer, "processDraggedMotionEvent").length > 0) alias processDraggedMotionEvent = org_allbinary_input_motion_MotionRecognizer.MotionRecognizer.processDraggedMotionEvent;
    

    this()
    {
        this.jfields_AllMotionRecognizer();
        this.id = AllMotionRecognizer.index++;
        this.motionGestureRecognizer = new MotionGestureRecognizer(this.id);
        this.touchButtonRecognizer = new TouchButtonRecognizer();
    }
    

    override void processStartMotionEvent(int x, int y, int deviceId, int modifiers)
    {
        if (this.touchButtonRecognizer.pressTouchButtonInput(x, y, deviceId)) {
            this.touchButtonProcessing = true;
        }
        if (!this.touchButtonProcessing) {
            CustomGPoint point = jcast!(CustomGPoint)(AllMotionRecognizer.pointCircularPool.getNextInstance());
            point.setX(x);
            point.setY(y);
            this.motionGestureRecognizer.processPressedMotionEvent(point, deviceId, modifiers);
        }
    }
    

    override void processEndMotionEvent(int x, int y, int deviceId, int modifiers)
    {
        if (this.touchButtonRecognizer.releaseTouchButtonInput(x, y, deviceId)) {
        }
        if (!this.touchButtonProcessing) {
            CustomGPoint point = jcast!(CustomGPoint)(AllMotionRecognizer.pointCircularPool.getNextInstance());
            point.setX(x);
            point.setY(y);
            this.motionGestureRecognizer.processReleasedMotionEvent(point, deviceId, modifiers);
        }
        if (this.touchButtonProcessing) {
            this.touchButtonProcessing = false;
        }
    }
    

    override void processDraggedMotionEvent(int x, int y, int deviceId, int modifiers)
    {
        if (this.touchButtonProcessing) {
            this.touchButtonRecognizer.pressTouchButtonInput(x, y, deviceId);
        }
        if (!this.touchButtonProcessing) {
            CustomGPoint point = jcast!(CustomGPoint)(AllMotionRecognizer.pointCircularPool.getNextInstance());
            point.setX(x);
            point.setY(y);
            this.motionGestureRecognizer.processDraggedMotionEvent(point, deviceId, modifiers);
        }
    }
    

    void processMovedMotionEvent(int x, int y, int deviceId, int modifiers)
    {
        if (x != this.lastX || y != this.lastY) {
            this.lastX = x;
            this.lastY = y;
            CustomGPoint point = jcast!(CustomGPoint)(AllMotionRecognizer.pointCircularPool.getNextInstance());
            point.setX(x);
            point.setY(y);
            this.motionGestureRecognizer.processMovedMotionEvent(point, deviceId, modifiers);
        }
    }
    

    void processScrolledMotionEvent(int x, int y, int deviceId, int modifiers)
    {
        CustomGPoint point = jcast!(CustomGPoint)(AllMotionRecognizer.pointCircularPool.getNextInstance());
        point.setX(x);
        point.setY(y);
        this.motionGestureRecognizer.processScrolledMotionEvent(point, deviceId, modifiers);
    }
    

    final MotionGestureRecognizer getMotionGestureRecognizer()
    {
        return this.motionGestureRecognizer;
    }
}

