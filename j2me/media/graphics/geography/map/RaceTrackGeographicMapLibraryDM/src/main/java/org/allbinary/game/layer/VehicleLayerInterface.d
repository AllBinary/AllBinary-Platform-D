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
module org_allbinary_game_layer_VehicleLayerInterface;

import jall;
static import org_allbinary_util_BasicArrayList;
static import org_allbinary_animation_RotationAnimation;
static import org_allbinary_layer_LayerInterface;
static import org_allbinary_logic_math_BasicDecimal;
static import org_allbinary_media_graphics_geography_map_GeographicMapCellHistory;
static import org_allbinary_media_graphics_geography_map_GeographicMapCellPositionTracking;
static import org_allbinary_game_layer_VehiclePropertiesCompositeInterface;

interface VehicleLayerInterface : JObject, org_allbinary_layer_LayerInterface.LayerInterface, org_allbinary_game_layer_VehiclePropertiesCompositeInterface.VehiclePropertiesCompositeInterface
{
    alias BasicArrayList = org_allbinary_util_BasicArrayList.BasicArrayList;
    alias RotationAnimation = org_allbinary_animation_RotationAnimation.RotationAnimation;
    alias LayerInterface = org_allbinary_layer_LayerInterface.LayerInterface;
    alias BasicDecimal = org_allbinary_logic_math_BasicDecimal.BasicDecimal;
    alias GeographicMapCellHistory = org_allbinary_media_graphics_geography_map_GeographicMapCellHistory.GeographicMapCellHistory;
    alias GeographicMapCellPositionTracking = org_allbinary_media_graphics_geography_map_GeographicMapCellPositionTracking.GeographicMapCellPositionTracking;
    alias VehiclePropertiesCompositeInterface = org_allbinary_game_layer_VehiclePropertiesCompositeInterface.VehiclePropertiesCompositeInterface;
    BasicArrayList getGameKeyEventList();
    BasicDecimal getSpeedBasicDecimal();
    bool isReadyForExplosion();
    RotationAnimation getRotationAnimationInterface();
    void setRotationAnimationInterface(RotationAnimation animationInterface);
    bool isDestroyed();
    bool isFinish();
    int getFinalPosition();
    void handleFinish();
    GeographicMapCellPositionTracking getGeographicMapCellPositionTracking();
    GeographicMapCellHistory[] getGeographicMapCellHistoryArray();
    void setGeographicMapCellHistoryArray(GeographicMapCellHistory[] geographicMapCellHistory);
}

