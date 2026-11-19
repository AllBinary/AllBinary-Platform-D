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
module org_allbinary_input_accelerometer_AccelerometerSensorFactory;

import jall;
static import org_allbinary_game_configuration_feature_Features;
static import org_allbinary_game_configuration_feature_SensorFeatureFactory;
static import org_allbinary_input_gyro_AllBinaryOrientationSensor;
static import org_allbinary_input_accelerometer_NoAccelerometerSensor;

class AccelerometerSensorFactory : JObjectBase
{
    alias Features = org_allbinary_game_configuration_feature_Features.Features;
    alias SensorFeatureFactory = org_allbinary_game_configuration_feature_SensorFeatureFactory.SensorFeatureFactory;
    alias AllBinaryOrientationSensor = org_allbinary_input_gyro_AllBinaryOrientationSensor.AllBinaryOrientationSensor;
    alias NoAccelerometerSensor = org_allbinary_input_accelerometer_NoAccelerometerSensor.NoAccelerometerSensor;
    private static __gshared AllBinaryOrientationSensor jcell_allBinaryAccelerometerSensor;
    private static ref AllBinaryOrientationSensor allBinaryAccelerometerSensor() { jclinit(); return jcell_allBinaryAccelerometerSensor; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_allBinaryAccelerometerSensor = AllBinaryOrientationSensor.NULL_ALLBINARY_ORIENTATION_SENSOR;
}
    

    static void init_()
    {
        Features features = Features.getInstance();
        SensorFeatureFactory sensorFeatureFactory = SensorFeatureFactory.getInstance();
        if (features.isFeature(sensorFeatureFactory.ORIENTATION_SENSORS)) {
            throw jthrowable(new JException("No Orientation Sensors"));
        } else if (features.isFeature(sensorFeatureFactory.SIMULATED_ORIENTATION_SENSORS)) {
            throw jthrowable(new JException("No Simulation Sensors"));
        } else if (features.isFeature(sensorFeatureFactory.NO_ORIENTATION)) {
            AccelerometerSensorFactory.allBinaryAccelerometerSensor = new NoAccelerometerSensor();
        } else {
            throw jthrowable(new JException("Not Such SensorFeature"));
        }
    }
    

    static AllBinaryOrientationSensor getInstance()
    {
        return AccelerometerSensorFactory.allBinaryAccelerometerSensor;
    }
}

