/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2002 AllBinary 
 *  
 * By agreeing to this license you and any business entity you represent are 
 * legally bound to the AllBinary Open License Version 1 legal agreement. 
 *  
 * You may obtain the AllBinary Open License Version 1 legal agreement from 
 * AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
 *  
 * Created By: Travis Berthelot  
 */
// Generated Code Do Not Modify
module org_allbinary_game_input_form_BuildingAdvancedRTSFormInput;

import jall;
static import org_allbinary_game_layer_AdvancedPlayerOwnedRTSLayers;
static import org_allbinary_game_layer_AdvancedRTSPlayerLayerInterface;
static import org_allbinary_game_layer_RTSLayer;
static import org_allbinary_game_layer_RTSLayerEvent;
static import org_allbinary_game_layer_RTSPlayerLayerInterface;
static import org_allbinary_game_layer_building_event_BuildingEventHandler;
static import org_allbinary_game_layer_building_event_LocalPlayerBuildingEventHandler;
static import org_allbinary_game_layer_waypoint_WaypointCellPositionHistory;
static import org_allbinary_logic_java_bool_BooleanFactory;
static import org_allbinary_game_identification_Group;
static import org_allbinary_game_layer_AllBinaryGameLayerManager;
static import org_allbinary_game_layer_NullPathFindingLayer;
static import org_allbinary_game_layer_hud_event_GameNotificationEvent;
static import org_allbinary_game_layer_hud_event_GameNotificationEventHandler;
static import org_allbinary_graphics_color_BasicColorFactory;
static import org_allbinary_layer_AllBinaryLayerManager;
static import org_allbinary_logic_math_SmallIntegerSingletonFactory;
static import org_allbinary_media_audio_ErrorSound;
static import org_allbinary_media_graphics_geography_map_BasicGeographicMap;
static import org_allbinary_media_graphics_geography_map_GeographicMapCompositeInterface;
static import org_allbinary_media_graphics_geography_map_drop_DropCellPositionHistory;
static import org_allbinary_game_input_form_BuildingRTSFormInput;

class BuildingAdvancedRTSFormInput : org_allbinary_game_input_form_BuildingRTSFormInput.BuildingRTSFormInput
{
    alias AdvancedPlayerOwnedRTSLayers = org_allbinary_game_layer_AdvancedPlayerOwnedRTSLayers.AdvancedPlayerOwnedRTSLayers;
    alias AdvancedRTSPlayerLayerInterface = org_allbinary_game_layer_AdvancedRTSPlayerLayerInterface.AdvancedRTSPlayerLayerInterface;
    alias RTSLayer = org_allbinary_game_layer_RTSLayer.RTSLayer;
    alias RTSLayerEvent = org_allbinary_game_layer_RTSLayerEvent.RTSLayerEvent;
    alias RTSPlayerLayerInterface = org_allbinary_game_layer_RTSPlayerLayerInterface.RTSPlayerLayerInterface;
    alias BuildingEventHandler = org_allbinary_game_layer_building_event_BuildingEventHandler.BuildingEventHandler;
    alias LocalPlayerBuildingEventHandler = org_allbinary_game_layer_building_event_LocalPlayerBuildingEventHandler.LocalPlayerBuildingEventHandler;
    alias WaypointCellPositionHistory = org_allbinary_game_layer_waypoint_WaypointCellPositionHistory.WaypointCellPositionHistory;
    alias BooleanFactory = org_allbinary_logic_java_bool_BooleanFactory.BooleanFactory;
    alias Group = org_allbinary_game_identification_Group.Group;
    alias AllBinaryGameLayerManager = org_allbinary_game_layer_AllBinaryGameLayerManager.AllBinaryGameLayerManager;
    alias NullPathFindingLayer = org_allbinary_game_layer_NullPathFindingLayer.NullPathFindingLayer;
    alias GameNotificationEvent = org_allbinary_game_layer_hud_event_GameNotificationEvent.GameNotificationEvent;
    alias GameNotificationEventHandler = org_allbinary_game_layer_hud_event_GameNotificationEventHandler.GameNotificationEventHandler;
    alias BasicColorFactory = org_allbinary_graphics_color_BasicColorFactory.BasicColorFactory;
    alias AllBinaryLayerManager = org_allbinary_layer_AllBinaryLayerManager.AllBinaryLayerManager;
    alias SmallIntegerSingletonFactory = org_allbinary_logic_math_SmallIntegerSingletonFactory.SmallIntegerSingletonFactory;
    alias ErrorSound = org_allbinary_media_audio_ErrorSound.ErrorSound;
    alias BasicGeographicMap = org_allbinary_media_graphics_geography_map_BasicGeographicMap.BasicGeographicMap;
    alias GeographicMapCompositeInterface = org_allbinary_media_graphics_geography_map_GeographicMapCompositeInterface.GeographicMapCompositeInterface;
    alias DropCellPositionHistory = org_allbinary_media_graphics_geography_map_drop_DropCellPositionHistory.DropCellPositionHistory;
    alias BuildingRTSFormInput = org_allbinary_game_input_form_BuildingRTSFormInput.BuildingRTSFormInput;
    GameNotificationEvent atLeastOneHouseGameNotificationEvent;
    private RTSLayerEvent BUILD_BUILDING_RTS_LAYER_EVENT;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_BuildingAdvancedRTSFormInput()
{
    this.BUILD_BUILDING_RTS_LAYER_EVENT = new RTSLayerEvent(NullPathFindingLayer.NULL_PATH_FINDING_LAYER);
}
    static if (__traits(hasMember, org_allbinary_game_input_form_BuildingRTSFormInput.BuildingRTSFormInput, "setAllBinaryGameLayerManager") && __traits(getOverloads, org_allbinary_game_input_form_BuildingRTSFormInput.BuildingRTSFormInput, "setAllBinaryGameLayerManager").length > 0) alias setAllBinaryGameLayerManager = org_allbinary_game_input_form_BuildingRTSFormInput.BuildingRTSFormInput.setAllBinaryGameLayerManager;
    static if (__traits(hasMember, org_allbinary_game_input_form_BuildingRTSFormInput.BuildingRTSFormInput, "isPositionBlocked") && __traits(getOverloads, org_allbinary_game_input_form_BuildingRTSFormInput.BuildingRTSFormInput, "isPositionBlocked").length > 0) alias isPositionBlocked = org_allbinary_game_input_form_BuildingRTSFormInput.BuildingRTSFormInput.isPositionBlocked;
    static if (__traits(hasMember, org_allbinary_game_input_form_BuildingRTSFormInput.BuildingRTSFormInput, "isBuildAttemptValid") && __traits(getOverloads, org_allbinary_game_input_form_BuildingRTSFormInput.BuildingRTSFormInput, "isBuildAttemptValid").length > 0) alias isBuildAttemptValid = org_allbinary_game_input_form_BuildingRTSFormInput.BuildingRTSFormInput.isBuildAttemptValid;
    static if (__traits(hasMember, org_allbinary_game_input_form_BuildingRTSFormInput.BuildingRTSFormInput, "add") && __traits(getOverloads, org_allbinary_game_input_form_BuildingRTSFormInput.BuildingRTSFormInput, "add").length > 0) alias add = org_allbinary_game_input_form_BuildingRTSFormInput.BuildingRTSFormInput.add;
    

    this(Group[] groupInterface, bool isUnitProducer)
    {
        super(groupInterface, isUnitProducer);
        this.jfields_BuildingAdvancedRTSFormInput();
        BasicColorFactory basicColorFactory = BasicColorFactory.getInstance();
        this.atLeastOneHouseGameNotificationEvent = new GameNotificationEvent(this, "Build At Least One House First", SmallIntegerSingletonFactory.getInstance().getAt(2), basicColorFactory.WHITE, BooleanFactory.getInstance().FALSE);
    }
    

    override void setAllBinaryGameLayerManager(AllBinaryGameLayerManager allBinaryGameLayerManager)
    {
        super.setAllBinaryGameLayerManager(allBinaryGameLayerManager);
        GeographicMapCompositeInterface geographicMapCompositeInterface = jcast!(GeographicMapCompositeInterface)(allBinaryGameLayerManager);
        BasicGeographicMap geographicMapInterface = geographicMapCompositeInterface.getGeographicMapInterface()[0];
        this.atLeastOneHouseGameNotificationEvent.setBasicColorP(geographicMapInterface.getForegroundBasicColor());
    }
    

    override bool isPositionBlocked()
    {
        if (DropCellPositionHistory.getInstance().isCellPositionWithDrop(this.getSelectedGeographicCellPosition()) || WaypointCellPositionHistory.getInstance().isCellPositionWithDrop(this.getSelectedGeographicCellPosition())) {
            return true;
        } else {
            return false;
        }
        return false;
    }
    

    override bool isBuildAttemptValid(RTSPlayerLayerInterface rtsPlayerLayerInterface, RTSLayer layerInterface)
    {
        AdvancedRTSPlayerLayerInterface advancedRTSPlayerLayerInterface = jcast!(AdvancedRTSPlayerLayerInterface)(rtsPlayerLayerInterface);
        AdvancedPlayerOwnedRTSLayers advancedPlayerOwnedRTSLayers = advancedRTSPlayerLayerInterface.getAdvancedPlayerOwnedRTSLayers();
        int totalHouses = advancedPlayerOwnedRTSLayers.getHouseList().size();
        if (totalHouses < 1 && jstring_indexOf(layerInterface.getName(), " House") < 0) {
            rtsPlayerLayerInterface.add(ErrorSound.getInstance());
            if (!rtsPlayerLayerInterface.implmentsArtificialIntelligenceCompositeInterface()) {
                GameNotificationEventHandler.getInstance().fireEvent(this.atLeastOneHouseGameNotificationEvent);
            }
            return false;
        }
        return super.isBuildAttemptValid(rtsPlayerLayerInterface, layerInterface);
    }
    

    override void add(RTSPlayerLayerInterface rtsPlayerLayerInterface, AllBinaryLayerManager layerManager, RTSLayer layerInterface)
    {
        this.BUILD_BUILDING_RTS_LAYER_EVENT.setRtsLayer(layerInterface);
        BuildingEventHandler.getInstance().fireEvent(this.BUILD_BUILDING_RTS_LAYER_EVENT);
        if ((jcast!(AdvancedRTSPlayerLayerInterface)(rtsPlayerLayerInterface)).isLocalPlayer()) {
            LocalPlayerBuildingEventHandler.getInstance().fireEvent(this.BUILD_BUILDING_RTS_LAYER_EVENT);
        }
        super.add(rtsPlayerLayerInterface, layerManager, layerInterface);
    }
}

