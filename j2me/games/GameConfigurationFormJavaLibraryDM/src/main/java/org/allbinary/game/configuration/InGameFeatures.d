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
module org_allbinary_game_configuration_InGameFeatures;

import jall;
static import org_allbinary_game_configuration_feature_Features;
static import org_allbinary_game_configuration_feature_GameFeatureChoiceGroups;
static import org_allbinary_game_configuration_feature_InGameFeatureChoiceGroups;
static import org_allbinary_game_configuration_feature_SensorFeatureFactory;
static import org_allbinary_game_configuration_feature_TouchFeatureFactory;
static import org_allbinary_init_Init;
static import org_allbinary_input_gyro_OrientationData;
static import org_allbinary_util_BasicArrayList;
static import org_allbinary_util_BasicArrayListD;

class InGameFeatures : org_allbinary_init_Init.Init
{
    alias Features = org_allbinary_game_configuration_feature_Features.Features;
    alias GameFeatureChoiceGroups = org_allbinary_game_configuration_feature_GameFeatureChoiceGroups.GameFeatureChoiceGroups;
    alias InGameFeatureChoiceGroups = org_allbinary_game_configuration_feature_InGameFeatureChoiceGroups.InGameFeatureChoiceGroups;
    alias SensorFeatureFactory = org_allbinary_game_configuration_feature_SensorFeatureFactory.SensorFeatureFactory;
    alias TouchFeatureFactory = org_allbinary_game_configuration_feature_TouchFeatureFactory.TouchFeatureFactory;
    alias Init = org_allbinary_init_Init.Init;
    alias OrientationData = org_allbinary_input_gyro_OrientationData.OrientationData;
    alias BasicArrayList = org_allbinary_util_BasicArrayList.BasicArrayList;
    alias BasicArrayListD = org_allbinary_util_BasicArrayListD.BasicArrayListD;
    static if (__traits(hasMember, org_allbinary_init_Init.Init, "init_") && __traits(getOverloads, org_allbinary_init_Init.Init, "init_").length > 0) alias init_ = org_allbinary_init_Init.Init.init_;
    

    override void init_()
    {
        string LABEL = "Screen Buttons";
        OrientationData orientationData = OrientationData.getInstance();
        BasicArrayList exclusiveOrientationSensorVector = jcast!(BasicArrayList)(GameFeatureChoiceGroups.getExclusiveInstance().get().get(orientationData.ORIENTATION_SENSOR_INPUT));
        InGameFeatureChoiceGroups inGameFeatureChoiceGroups = InGameFeatureChoiceGroups.getExclusiveInstance();
        if (exclusiveOrientationSensorVector !is null) {
            JObject inGameExclusiveOrientationSensorVectorCanBeNull = inGameFeatureChoiceGroups.get().get(orientationData.ORIENTATION_SENSOR_INPUT);
            if (inGameExclusiveOrientationSensorVectorCanBeNull is null) {
                this.addToInGameMenu();
            } else {
                BasicArrayList inGameExclusiveOrientationSensorVector = jcast!(BasicArrayList)(inGameExclusiveOrientationSensorVectorCanBeNull);
                if (inGameExclusiveOrientationSensorVector.size() == 0) {
                    this.addToInGameMenu();
                }
            }
        }
        Features features = Features.getInstance();
        if (features.isFeature(TouchFeatureFactory.getInstance().SHOW_SCREEN_BUTTONS) || features.isFeature(TouchFeatureFactory.getInstance().AUTO_HIDE_SHOW_SCREEN_BUTTONS) || features.isFeature(TouchFeatureFactory.getInstance().HIDE_SCREEN_BUTTONS)) {
            BasicArrayList exclusiveScreenButtonsVector = new BasicArrayListD();
            TouchFeatureFactory touchFeatureFactory = TouchFeatureFactory.getInstance();
            exclusiveScreenButtonsVector.add(touchFeatureFactory.AUTO_HIDE_SHOW_SCREEN_BUTTONS);
            exclusiveScreenButtonsVector.add(touchFeatureFactory.SHOW_SCREEN_BUTTONS);
            exclusiveScreenButtonsVector.add(touchFeatureFactory.HIDE_SCREEN_BUTTONS);
            inGameFeatureChoiceGroups.add(LABEL, exclusiveScreenButtonsVector);
        }
    }
    

    private void addToInGameMenu()
    {
        OrientationData orientationData = OrientationData.getInstance();
        BasicArrayList inGameExclusiveOrientationSensorVector = new BasicArrayListD();
        inGameExclusiveOrientationSensorVector.add(SensorFeatureFactory.getInstance().ORIENTATION_SENSORS);
        inGameExclusiveOrientationSensorVector.add(SensorFeatureFactory.getInstance().NO_ORIENTATION);
        InGameFeatureChoiceGroups.getExclusiveInstance().add(orientationData.ORIENTATION_SENSOR_INPUT, inGameExclusiveOrientationSensorVector);
    }
    

    bool isAny()
    {
        Features features = Features.getInstance();
        TouchFeatureFactory touchFeatureFactory = TouchFeatureFactory.getInstance();
        if (features.isFeature(touchFeatureFactory.SHOW_SCREEN_BUTTONS) || features.isFeature(touchFeatureFactory.AUTO_HIDE_SHOW_SCREEN_BUTTONS) || features.isFeature(touchFeatureFactory.HIDE_SCREEN_BUTTONS)) {
            return true;
        }
        BasicArrayList exclusiveOrientationSensorVector = jcast!(BasicArrayList)(GameFeatureChoiceGroups.getExclusiveInstance().get().get(OrientationData.getInstance().ORIENTATION_SENSOR_INPUT));
        if (exclusiveOrientationSensorVector !is null) {
            return true;
        }
        return false;
    }
}

