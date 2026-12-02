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
module org_allbinary_input_gyro_AccelerometerSensorUpdateProcessor;

import jall;
static import org_allbinary_canvas_Processor;
static import org_allbinary_game_configuration_feature_Features;
static import org_allbinary_game_configuration_feature_SensorFeatureFactory;
static import org_allbinary_game_input_motion_action_NoCompleteMotionGestureInputEventListener;
static import org_allbinary_game_input_motion_action_SingleKeyPressGameKeyFromMotionGestureEventListener;
static import org_allbinary_input_accelerometer_AccelerometerSensorFactory;

class AccelerometerSensorUpdateProcessor : org_allbinary_canvas_Processor.Processor
{
    alias Processor = org_allbinary_canvas_Processor.Processor;
    alias Features = org_allbinary_game_configuration_feature_Features.Features;
    alias SensorFeatureFactory = org_allbinary_game_configuration_feature_SensorFeatureFactory.SensorFeatureFactory;
    alias NoCompleteMotionGestureInputEventListener = org_allbinary_game_input_motion_action_NoCompleteMotionGestureInputEventListener.NoCompleteMotionGestureInputEventListener;
    alias SingleKeyPressGameKeyFromMotionGestureEventListener = org_allbinary_game_input_motion_action_SingleKeyPressGameKeyFromMotionGestureEventListener.SingleKeyPressGameKeyFromMotionGestureEventListener;
    alias AccelerometerSensorFactory = org_allbinary_input_accelerometer_AccelerometerSensorFactory.AccelerometerSensorFactory;
    static if (__traits(hasMember, org_allbinary_canvas_Processor.Processor, "process") && __traits(getOverloads, org_allbinary_canvas_Processor.Processor, "process").length > 0) alias process = org_allbinary_canvas_Processor.Processor.process;
    

    override void process()
    {
        SensorFeatureFactory sensorFeatureFactory = SensorFeatureFactory.getInstance();
        if (Features.getInstance().isFeature(sensorFeatureFactory.ORIENTATION_SENSORS)) {
            AccelerometerSensorFactory.getInstance().setCompleteMotionGestureInputEventListener(new SingleKeyPressGameKeyFromMotionGestureEventListener());
        } else if (Features.getInstance().isFeature(sensorFeatureFactory.SIMULATED_ORIENTATION_SENSORS)) {
            AccelerometerSensorFactory.getInstance().setCompleteMotionGestureInputEventListener(new SingleKeyPressGameKeyFromMotionGestureEventListener());
        } else if (Features.getInstance().isFeature(sensorFeatureFactory.NO_ORIENTATION)) {
            AccelerometerSensorFactory.getInstance().setCompleteMotionGestureInputEventListener(NoCompleteMotionGestureInputEventListener.getInstance());
        } else {
            throw jthrowable(new JException("Sensor Feature Not Set"));
        }
    }
}

