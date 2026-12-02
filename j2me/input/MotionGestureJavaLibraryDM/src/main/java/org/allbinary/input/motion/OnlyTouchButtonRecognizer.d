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
module org_allbinary_input_motion_OnlyTouchButtonRecognizer;

import jall;
static import org_allbinary_input_motion_button_TouchButtonRecognizer;
static import org_allbinary_input_motion_MotionRecognizer;

class OnlyTouchButtonRecognizer : org_allbinary_input_motion_MotionRecognizer.MotionRecognizer
{
    alias TouchButtonRecognizer = org_allbinary_input_motion_button_TouchButtonRecognizer.TouchButtonRecognizer;
    alias MotionRecognizer = org_allbinary_input_motion_MotionRecognizer.MotionRecognizer;
    private TouchButtonRecognizer touchButtonRecognizer;
    private bool touchButtonProcessing = false;
    static if (__traits(hasMember, org_allbinary_input_motion_MotionRecognizer.MotionRecognizer, "processStartMotionEvent") && __traits(getOverloads, org_allbinary_input_motion_MotionRecognizer.MotionRecognizer, "processStartMotionEvent").length > 0) alias processStartMotionEvent = org_allbinary_input_motion_MotionRecognizer.MotionRecognizer.processStartMotionEvent;
    static if (__traits(hasMember, org_allbinary_input_motion_MotionRecognizer.MotionRecognizer, "processEndMotionEvent") && __traits(getOverloads, org_allbinary_input_motion_MotionRecognizer.MotionRecognizer, "processEndMotionEvent").length > 0) alias processEndMotionEvent = org_allbinary_input_motion_MotionRecognizer.MotionRecognizer.processEndMotionEvent;
    static if (__traits(hasMember, org_allbinary_input_motion_MotionRecognizer.MotionRecognizer, "processDraggedMotionEvent") && __traits(getOverloads, org_allbinary_input_motion_MotionRecognizer.MotionRecognizer, "processDraggedMotionEvent").length > 0) alias processDraggedMotionEvent = org_allbinary_input_motion_MotionRecognizer.MotionRecognizer.processDraggedMotionEvent;
    

    this()
    {
        this.touchButtonRecognizer = new TouchButtonRecognizer();
    }
    

    override void processStartMotionEvent(int x, int y, int deviceId, int modifiers)
    {
        if (this.touchButtonRecognizer.pressTouchButtonInput(x, y, deviceId)) {
            this.touchButtonProcessing = true;
        }
    }
    

    override void processEndMotionEvent(int x, int y, int deviceId, int modifiers)
    {
        if (this.touchButtonProcessing) {
            this.touchButtonProcessing = false;
        }
        if (this.touchButtonRecognizer.releaseTouchButtonInput(x, y, deviceId)) {
            return;
        }
    }
    

    override void processDraggedMotionEvent(int x, int y, int deviceId, int modifiers)
    {
        if (this.touchButtonProcessing) {
            this.touchButtonRecognizer.pressTouchButtonInput(x, y, deviceId);
        }
    }
}

