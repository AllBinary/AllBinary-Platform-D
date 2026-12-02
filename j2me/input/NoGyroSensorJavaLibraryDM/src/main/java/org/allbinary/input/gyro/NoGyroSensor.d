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
module org_allbinary_input_gyro_NoGyroSensor;

import jall;
static import org_allbinary_input_AllBinarySensorListener;
static import org_allbinary_logic_math_Orientation;
static import org_allbinary_input_gyro_AllBinaryOrientationSensor;

class NoGyroSensor : org_allbinary_input_gyro_AllBinaryOrientationSensor.AllBinaryOrientationSensor, org_allbinary_input_AllBinarySensorListener.AllBinarySensorListener
{
    alias AllBinarySensorListener = org_allbinary_input_AllBinarySensorListener.AllBinarySensorListener;
    alias Orientation = org_allbinary_logic_math_Orientation.Orientation;
    alias AllBinaryOrientationSensor = org_allbinary_input_gyro_AllBinaryOrientationSensor.AllBinaryOrientationSensor;
    static if (__traits(hasMember, org_allbinary_input_gyro_AllBinaryOrientationSensor.AllBinaryOrientationSensor, "getOrientation") && __traits(getOverloads, org_allbinary_input_gyro_AllBinaryOrientationSensor.AllBinaryOrientationSensor, "getOrientation").length > 0) alias getOrientation = org_allbinary_input_gyro_AllBinaryOrientationSensor.AllBinaryOrientationSensor.getOrientation;
    static if (__traits(hasMember, org_allbinary_input_gyro_AllBinaryOrientationSensor.AllBinaryOrientationSensor, "onSensorChange") && __traits(getOverloads, org_allbinary_input_gyro_AllBinaryOrientationSensor.AllBinaryOrientationSensor, "onSensorChange").length > 0) alias onSensorChange = org_allbinary_input_gyro_AllBinaryOrientationSensor.AllBinaryOrientationSensor.onSensorChange;
    

    this()
    {
        this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.CONSTRUCTOR);
    }
    

    override Orientation getOrientation()
    {
        return Orientation.NONE;
    }
    

    override void onSensorChange()
    {
    }
}

