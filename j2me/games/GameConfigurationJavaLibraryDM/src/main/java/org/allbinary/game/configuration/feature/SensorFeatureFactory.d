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
module org_allbinary_game_configuration_feature_SensorFeatureFactory;

import jall;
static import org_allbinary_game_configuration_feature_SensorFeature;

class SensorFeatureFactory : JObjectBase
{
    alias SensorFeature = org_allbinary_game_configuration_feature_SensorFeature.SensorFeature;
    SensorFeature NO_ORIENTATION;
    SensorFeature ORIENTATION_SENSORS;
    SensorFeature SIMULATED_ORIENTATION_SENSORS;
    SensorFeature YAW;
    SensorFeature YAW_MINUS_RIGHT_PLUS_LEFT;
    SensorFeature YAW_MINUS_LEFT_PLUS_RIGHT;
    SensorFeature PITCH;
    SensorFeature ROLL;
    private static __gshared SensorFeatureFactory jcell_instance;
    private static ref SensorFeatureFactory instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new SensorFeatureFactory();
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_SensorFeatureFactory()
{
    this.NO_ORIENTATION = new SensorFeature("No Orientation");
    this.ORIENTATION_SENSORS = new SensorFeature("Orientation Sensors");
    this.SIMULATED_ORIENTATION_SENSORS = new SensorFeature("Simulated Orientation Sensors");
    this.YAW = new SensorFeature("Yaw");
    this.YAW_MINUS_RIGHT_PLUS_LEFT = new SensorFeature("Yaw -Right +Left");
    this.YAW_MINUS_LEFT_PLUS_RIGHT = new SensorFeature("Yaw -Left +Right ");
    this.PITCH = new SensorFeature("Pitch");
    this.ROLL = new SensorFeature("Roll");
}
    

    static SensorFeatureFactory getInstance()
    {
        return SensorFeatureFactory.instance;
    }
    

    this()
    {
        this.jfields_SensorFeatureFactory();
    }
}

