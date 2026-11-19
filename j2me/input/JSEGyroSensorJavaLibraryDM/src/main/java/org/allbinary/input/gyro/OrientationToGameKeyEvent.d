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
module org_allbinary_input_gyro_OrientationToGameKeyEvent;

import jall;
static import org_allbinary_game_configuration_feature_Features;
static import org_allbinary_game_configuration_feature_SensorFeatureFactory;
static import org_allbinary_logic_math_Orientation;
static import org_allbinary_input_gyro_AllBinaryOrientationSensor;
static import org_allbinary_input_gyro_NoGyroSensor;

class OrientationToGameKeyEvent : JObjectBase
{
    alias Features = org_allbinary_game_configuration_feature_Features.Features;
    alias SensorFeatureFactory = org_allbinary_game_configuration_feature_SensorFeatureFactory.SensorFeatureFactory;
    alias Orientation = org_allbinary_logic_math_Orientation.Orientation;
    alias AllBinaryOrientationSensor = org_allbinary_input_gyro_AllBinaryOrientationSensor.AllBinaryOrientationSensor;
    alias NoGyroSensor = org_allbinary_input_gyro_NoGyroSensor.NoGyroSensor;
    private AllBinaryOrientationSensor allBinaryGyroSensor;
    private int MIN = 15;
    

    this()
    {
        if (Features.getInstance().isFeature(SensorFeatureFactory.getInstance().NO_ORIENTATION)) {
            this.allBinaryGyroSensor = new NoGyroSensor();
        } else {
            throw jthrowable(new JException("Not Such Feature"));
        }
    }
    

    void setAllBinaryGyroSensor(AllBinaryOrientationSensor allBinaryGyroSensor)
    {
        this.allBinaryGyroSensor = allBinaryGyroSensor;
    }
    

    AllBinaryOrientationSensor getAllBinaryGyroSensor()
    {
        return this.allBinaryGyroSensor;
    }
    

    void process()
    {
    }
    

    private void updateGameKeyEvents(Orientation orientation, int yaw, int pitch, int roll)
    {
    }
}

