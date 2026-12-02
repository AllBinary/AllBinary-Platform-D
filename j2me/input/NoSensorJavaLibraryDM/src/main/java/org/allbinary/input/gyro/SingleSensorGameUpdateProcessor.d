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
static import org_allbinary_input_gyro_SensorGameUpdateProcessor;

class SingleSensorGameUpdateProcessor : org_allbinary_input_gyro_SensorGameUpdateProcessor.SensorGameUpdateProcessor
{
    alias SensorGameUpdateProcessor = org_allbinary_input_gyro_SensorGameUpdateProcessor.SensorGameUpdateProcessor;
    static if (__traits(hasMember, org_allbinary_input_gyro_SensorGameUpdateProcessor.SensorGameUpdateProcessor, "process") && __traits(getOverloads, org_allbinary_input_gyro_SensorGameUpdateProcessor.SensorGameUpdateProcessor, "process").length > 0) alias process = org_allbinary_input_gyro_SensorGameUpdateProcessor.SensorGameUpdateProcessor.process;
    static if (__traits(hasMember, org_allbinary_input_gyro_SensorGameUpdateProcessor.SensorGameUpdateProcessor, "sendNotifications") && __traits(getOverloads, org_allbinary_input_gyro_SensorGameUpdateProcessor.SensorGameUpdateProcessor, "sendNotifications").length > 0) alias sendNotifications = org_allbinary_input_gyro_SensorGameUpdateProcessor.SensorGameUpdateProcessor.sendNotifications;
    

    override void process(JObject anyType)
    {
    }
    

    override void sendNotifications(JObject anyType)
    {
    }
}

