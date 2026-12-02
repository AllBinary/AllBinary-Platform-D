/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2022 AllBinary 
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
module org_allbinary_game_layer_PathFindingLayerInterface;

import jall;
static import org_allbinary_game_combat_destroy_DestroyableInterface;
static import org_allbinary_game_identification_GroupInterfaceCompositeInterface;
static import org_allbinary_game_input_GameKeyEventSourceInterface;
static import org_allbinary_game_layer_waypoint_WaypointLayerInterface;
static import org_allbinary_util_BasicArrayList;
static import org_allbinary_game_layer_GeographicMapCellPositionAreaBase;
static import org_allbinary_game_layer_SelectionHudPaintable;
static import org_allbinary_game_layer_RTSLayer2LogHelper;

interface PathFindingLayerInterface : JObject, org_allbinary_game_layer_waypoint_WaypointLayerInterface.WaypointLayerInterface, org_allbinary_game_input_GameKeyEventSourceInterface.GameKeyEventSourceInterface, org_allbinary_game_identification_GroupInterfaceCompositeInterface.GroupInterfaceCompositeInterface, org_allbinary_game_combat_destroy_DestroyableInterface.DestroyableInterface
{
    alias DestroyableInterface = org_allbinary_game_combat_destroy_DestroyableInterface.DestroyableInterface;
    alias GroupInterfaceCompositeInterface = org_allbinary_game_identification_GroupInterfaceCompositeInterface.GroupInterfaceCompositeInterface;
    alias GameKeyEventSourceInterface = org_allbinary_game_input_GameKeyEventSourceInterface.GameKeyEventSourceInterface;
    alias WaypointLayerInterface = org_allbinary_game_layer_waypoint_WaypointLayerInterface.WaypointLayerInterface;
    alias BasicArrayList = org_allbinary_util_BasicArrayList.BasicArrayList;
    alias GeographicMapCellPositionAreaBase = org_allbinary_game_layer_GeographicMapCellPositionAreaBase.GeographicMapCellPositionAreaBase;
    alias SelectionHudPaintable = org_allbinary_game_layer_SelectionHudPaintable.SelectionHudPaintable;
    alias RTSLayer2LogHelper = org_allbinary_game_layer_RTSLayer2LogHelper.RTSLayer2LogHelper;
    BasicArrayList getEndGeographicMapCellPositionList();
    bool shouldHandleStartSameAsEnd();
    GeographicMapCellPositionAreaBase getGeographicMapCellPositionArea();
    SelectionHudPaintable getHudPaintable();
    void handleCost(PathFindingLayerInterface ownerLayer);
    PathFindingLayerInterface getParentLayer();
    RTSLayer2LogHelper getRTSLayer2LogHelper();
    void setTarget(PathFindingLayerInterface targetGameLayer);
}

