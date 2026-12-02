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
module org_allbinary_input_gyro_SingleSensorGameUpdateProcessor;

import jall;
static import org_allbinary_canvas_Processor;
static import org_allbinary_input_gyro_SensorGameUpdateProcessor;
static import org_allbinary_input_gyro_AccelerometerSensorUpdateProcessor;
static import org_allbinary_input_gyro_GyroSensorUpdateProcessor;

class SingleSensorGameUpdateProcessor : org_allbinary_input_gyro_SensorGameUpdateProcessor.SensorGameUpdateProcessor
{
    alias Processor = org_allbinary_canvas_Processor.Processor;
    alias SensorGameUpdateProcessor = org_allbinary_input_gyro_SensorGameUpdateProcessor.SensorGameUpdateProcessor;
    alias AccelerometerSensorUpdateProcessor = org_allbinary_input_gyro_AccelerometerSensorUpdateProcessor.AccelerometerSensorUpdateProcessor;
    alias GyroSensorUpdateProcessor = org_allbinary_input_gyro_GyroSensorUpdateProcessor.GyroSensorUpdateProcessor;
    private Processor accelerometerSensorUpdateProcessor;
    private Processor gyroSensorUpdateProcessor;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_SingleSensorGameUpdateProcessor()
{
    this.accelerometerSensorUpdateProcessor = new AccelerometerSensorUpdateProcessor();
    this.gyroSensorUpdateProcessor = new GyroSensorUpdateProcessor();
}

this()
{
    this.jfields_SingleSensorGameUpdateProcessor();
}
    static if (__traits(hasMember, org_allbinary_input_gyro_SensorGameUpdateProcessor.SensorGameUpdateProcessor, "process") && __traits(getOverloads, org_allbinary_input_gyro_SensorGameUpdateProcessor.SensorGameUpdateProcessor, "process").length > 0) alias process = org_allbinary_input_gyro_SensorGameUpdateProcessor.SensorGameUpdateProcessor.process;
    static if (__traits(hasMember, org_allbinary_input_gyro_SensorGameUpdateProcessor.SensorGameUpdateProcessor, "sendNotifications") && __traits(getOverloads, org_allbinary_input_gyro_SensorGameUpdateProcessor.SensorGameUpdateProcessor, "sendNotifications").length > 0) alias sendNotifications = org_allbinary_input_gyro_SensorGameUpdateProcessor.SensorGameUpdateProcessor.sendNotifications;
    

    override void process(JObject anyType)
    {
        this.setNoSensors();
    }
    

    override void sendNotifications(JObject anyType)
    {
    }
}

