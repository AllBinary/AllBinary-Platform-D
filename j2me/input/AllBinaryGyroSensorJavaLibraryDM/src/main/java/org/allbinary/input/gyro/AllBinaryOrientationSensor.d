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
module org_allbinary_input_gyro_AllBinaryOrientationSensor;

import jall;
static import org_allbinary_game_input_CompleteMotionGestureInputEventListenerInterface;
static import org_allbinary_game_input_motion_action_NoCompleteMotionGestureInputEventListener;
static import org_allbinary_input_AllBinarySensor;
static import org_allbinary_logic_math_Orientation;
static import org_allbinary_logic_math_PrimitiveFloatUtil;

class AllBinaryOrientationSensor : org_allbinary_input_AllBinarySensor.AllBinarySensor
{
    alias CompleteMotionGestureInputEventListenerInterface = org_allbinary_game_input_CompleteMotionGestureInputEventListenerInterface.CompleteMotionGestureInputEventListenerInterface;
    alias NoCompleteMotionGestureInputEventListener = org_allbinary_game_input_motion_action_NoCompleteMotionGestureInputEventListener.NoCompleteMotionGestureInputEventListener;
    alias AllBinarySensor = org_allbinary_input_AllBinarySensor.AllBinarySensor;
    alias Orientation = org_allbinary_logic_math_Orientation.Orientation;
    alias PrimitiveFloatUtil = org_allbinary_logic_math_PrimitiveFloatUtil.PrimitiveFloatUtil;
    float[] sensorDataFloatArray;
    CompleteMotionGestureInputEventListenerInterface listener;
    private static __gshared AllBinaryOrientationSensor jcell_NULL_ALLBINARY_ORIENTATION_SENSOR;
    static ref AllBinaryOrientationSensor NULL_ALLBINARY_ORIENTATION_SENSOR() { jclinit(); return jcell_NULL_ALLBINARY_ORIENTATION_SENSOR; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_NULL_ALLBINARY_ORIENTATION_SENSOR = new AllBinaryOrientationSensor();
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_AllBinaryOrientationSensor()
{
    this.sensorDataFloatArray = PrimitiveFloatUtil.getArrayInstance();
    this.listener = NoCompleteMotionGestureInputEventListener.getInstance();
}
    

    void setCompleteMotionGestureInputEventListener(CompleteMotionGestureInputEventListenerInterface completeMotionGestureInputEventListenerInterface)
    {
        this.listener = completeMotionGestureInputEventListenerInterface;
    }
    

    this()
    {
        this.jfields_AllBinaryOrientationSensor();
    }
    

    Orientation getOrientation()
    {
        throw jthrowable(new JException(this.commonStrings.NOT_IMPLEMENTED));
    }
}

