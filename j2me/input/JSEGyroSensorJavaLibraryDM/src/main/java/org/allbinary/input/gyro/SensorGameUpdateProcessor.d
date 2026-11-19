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
module org_allbinary_input_gyro_SensorGameUpdateProcessor;

import jall;
static import org_allbinary_game_input_motion_action_NoCompleteMotionGestureInputEventListener;
static import org_allbinary_input_AllBinarySensor;
static import org_allbinary_input_NoAllBinarySensor;
static import org_allbinary_input_accelerometer_AccelerometerSensorFactory;
static import org_allbinary_input_gyro_GyroSensorFactory;

class SensorGameUpdateProcessor : JObjectBase
{
    alias NoCompleteMotionGestureInputEventListener = org_allbinary_game_input_motion_action_NoCompleteMotionGestureInputEventListener.NoCompleteMotionGestureInputEventListener;
    alias AllBinarySensor = org_allbinary_input_AllBinarySensor.AllBinarySensor;
    alias NoAllBinarySensor = org_allbinary_input_NoAllBinarySensor.NoAllBinarySensor;
    alias AccelerometerSensorFactory = org_allbinary_input_accelerometer_AccelerometerSensorFactory.AccelerometerSensorFactory;
    alias GyroSensorFactory = org_allbinary_input_gyro_GyroSensorFactory.GyroSensorFactory;
    private AllBinarySensor inputSensor;
    

    void setInputSensor(AllBinarySensor inputSensor)
    {
        this.inputSensor = inputSensor;
    }
    

    AllBinarySensor getInputSensor()
    {
        return this.inputSensor;
    }
    

    void process(JObject anyType)
    {
    }
    

    void sendNotifications(JObject anyType)
    {
    }
    

    bool isAnySensor()
    {
        if (this.inputSensor is NoAllBinarySensor.getInstance()) {
            return false;
        } else {
            return true;
        }
        return false;
    }
    

    void setNoSensors()
    {
        GyroSensorFactory.getInstance().setCompleteMotionGestureInputEventListener(NoCompleteMotionGestureInputEventListener.getInstance());
        AccelerometerSensorFactory.getInstance().setCompleteMotionGestureInputEventListener(NoCompleteMotionGestureInputEventListener.getInstance());
        this.setInputSensor(NoAllBinarySensor.getInstance());
    }
}

