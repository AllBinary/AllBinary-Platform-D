/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2025 AllBinary 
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
module org_allbinary_game_layer_AdvancedRTSProperties;

import jall;
static import org_allbinary_animation_transition_shake_NoShakeAnimationListener;
static import org_allbinary_animation_transition_shake_ShakeAnimationListener;
static import org_allbinary_animation_transition_shake_ShakeAnimationListenerFactory;
static import org_allbinary_game_configuration_GameConfigurationCentral;
static import org_allbinary_game_tick_TickableInterface;
static import org_allbinary_media_AllBinaryNoVibration;
static import org_allbinary_media_AllBinaryVibration;
static import org_allbinary_media_AllBinaryVibrationME;
static import org_allbinary_game_layer_WaypointBehaviorBase;

class AdvancedRTSProperties : JObjectBase
{
    alias NoShakeAnimationListener = org_allbinary_animation_transition_shake_NoShakeAnimationListener.NoShakeAnimationListener;
    alias ShakeAnimationListener = org_allbinary_animation_transition_shake_ShakeAnimationListener.ShakeAnimationListener;
    alias ShakeAnimationListenerFactory = org_allbinary_animation_transition_shake_ShakeAnimationListenerFactory.ShakeAnimationListenerFactory;
    alias GameConfigurationCentral = org_allbinary_game_configuration_GameConfigurationCentral.GameConfigurationCentral;
    alias TickableInterface = org_allbinary_game_tick_TickableInterface.TickableInterface;
    alias AllBinaryNoVibration = org_allbinary_media_AllBinaryNoVibration.AllBinaryNoVibration;
    alias AllBinaryVibration = org_allbinary_media_AllBinaryVibration.AllBinaryVibration;
    alias AllBinaryVibrationME = org_allbinary_media_AllBinaryVibrationME.AllBinaryVibrationME;
    alias WaypointBehaviorBase = org_allbinary_game_layer_WaypointBehaviorBase.WaypointBehaviorBase;
    ShakeAnimationListener shakeListener;
    AllBinaryVibrationME vibration;
    int duration;
    TickableInterface waypointBehaviorBase;
    

    static AdvancedRTSProperties createPropertiesSimulated()
    {
        return new AdvancedRTSProperties(NoShakeAnimationListener.NO_SHAKE_ANIMATION_LISTENER, AllBinaryNoVibration.NO_VIBRATION, 0, new WaypointBehaviorBase());
    }
    

    static AdvancedRTSProperties createProperties()
    {
        return new AdvancedRTSProperties(ShakeAnimationListenerFactory.getInstance(), AllBinaryVibration.getInstance(), GameConfigurationCentral.getInstance().VIBRATION.getValue().intValue() * 100, new WaypointBehaviorBase());
    }
    

    this(ShakeAnimationListener shakeListener, AllBinaryVibrationME vibration, int duration, TickableInterface waypointBehaviorBase)
    {
        this.shakeListener = shakeListener;
        this.vibration = vibration;
        this.duration = duration;
        this.waypointBehaviorBase = waypointBehaviorBase;
    }
}

