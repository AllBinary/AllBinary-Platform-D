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
module org_allbinary_input_gyro_GyroSensorFactory;

import jall;
static import org_allbinary_input_gyro_AllBinaryOrientationSensor;
static import org_allbinary_input_gyro_NoGyroSensor;

class GyroSensorFactory : JObjectBase
{
    alias AllBinaryOrientationSensor = org_allbinary_input_gyro_AllBinaryOrientationSensor.AllBinaryOrientationSensor;
    alias NoGyroSensor = org_allbinary_input_gyro_NoGyroSensor.NoGyroSensor;
    private static __gshared AllBinaryOrientationSensor jcell_allBinaryGyroSensor;
    private static ref AllBinaryOrientationSensor allBinaryGyroSensor() { jclinit(); return jcell_allBinaryGyroSensor; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_allBinaryGyroSensor = AllBinaryOrientationSensor.NULL_ALLBINARY_ORIENTATION_SENSOR;
}
    

    static void init_()
    {
        GyroSensorFactory.allBinaryGyroSensor = new NoGyroSensor();
    }
    

    static AllBinaryOrientationSensor getInstance()
    {
        return GyroSensorFactory.allBinaryGyroSensor;
    }
}

