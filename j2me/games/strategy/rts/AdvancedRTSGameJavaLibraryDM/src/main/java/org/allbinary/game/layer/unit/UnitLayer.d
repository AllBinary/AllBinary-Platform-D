/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2006 AllBinary 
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
module org_allbinary_game_layer_unit_UnitLayer;

import jall;
static import javax_microedition_lcdui_Canvas;
static import javax_microedition_lcdui_Graphics;
static import org_allbinary_J2MEUtil;
static import org_allbinary_ag_weapon_media_audio_ExplosionBasicSound;
static import org_allbinary_animation_Animation;
static import org_allbinary_animation_AnimationInterfaceFactoryInterface;
static import org_allbinary_animation_FeaturedAnimationInterfaceFactoryInterfaceFactory;
static import org_allbinary_animation_IndexedAnimation;
static import org_allbinary_animation_NullAnimationFactory;
static import org_allbinary_animation_NullIndexedAnimationFactory;
static import org_allbinary_animation_ProceduralAnimationInterfaceFactoryInterface;
static import org_allbinary_animation_RotationAnimation;
static import org_allbinary_animation_caption_CaptionAnimationHelper;
static import org_allbinary_animation_caption_CaptionAnimationHelperBase;
static import org_allbinary_animation_vector_AdjustedCircleAnimation;
static import org_allbinary_direction_Direction;
static import org_allbinary_game_combat_damage_DamageFloaters;
static import org_allbinary_game_combat_damage_PtsDamageFloaters;
static import org_allbinary_game_combat_weapon_WeaponProperties;
static import org_allbinary_game_configuration_feature_Features;
static import org_allbinary_game_configuration_feature_GameFeatureFactory;
static import org_allbinary_game_graphics_hud_BasicHudFactory;
static import org_allbinary_game_health_Health;
static import org_allbinary_game_health_HealthBar;
static import org_allbinary_game_health_HealthBarTwodAnimation;
static import org_allbinary_game_identification_Group;
static import org_allbinary_game_identification_GroupCommonFactory;
static import org_allbinary_game_input_event_GameKeyEvent;
static import org_allbinary_game_input_event_GameKeyEventFactory;
static import org_allbinary_game_input_event_GameKeyEventUtil;
static import org_allbinary_game_input_form_VisibleCellPositionsSingleton;
static import org_allbinary_game_input_form_WaypointRTSFormInput;
static import org_allbinary_game_layer_AdvancedRTSGameLayer;
static import org_allbinary_game_layer_AdvancedRTSProperties;
static import org_allbinary_game_layer_AllBinaryGameLayerManager;
static import org_allbinary_game_layer_AllBinaryTiledLayer;
static import org_allbinary_game_layer_LayerCaptionResources;
static import org_allbinary_game_layer_LinePathRelativeAnimation;
static import org_allbinary_game_layer_PathAnimation;
static import org_allbinary_game_layer_PathFindingLayerInterface;
static import org_allbinary_game_layer_RTSLayer2LogHelper;
static import org_allbinary_game_layer_RTSLayer2SelectedLogHelper;
static import org_allbinary_game_layer_RTSLayerEvent;
static import org_allbinary_game_layer_RTSLayerHudPaintable;
static import org_allbinary_game_layer_RTSLayerLogHelper;
static import org_allbinary_game_layer_RTSLayerSelectedLogHelper;
static import org_allbinary_game_layer_RTSPlayerLayerInterface;
static import org_allbinary_game_layer_SelectionHudPaintable;
static import org_allbinary_game_layer_SensorActionFactory;
static import org_allbinary_game_layer_SteeringVisitor;
static import org_allbinary_game_layer_TiledLayerUtil;
static import org_allbinary_game_layer_VehicleFrictionProperties;
static import org_allbinary_game_layer_VehicleProperties;
static import org_allbinary_game_layer_WaypointBehaviorBase;
static import org_allbinary_game_layer_building_BuildingLayer;
static import org_allbinary_game_layer_building_event_BuildingEventHandler;
static import org_allbinary_game_layer_building_event_BuildingEventListenerInterface;
static import org_allbinary_game_layer_capital_event_CapitalEvent;
static import org_allbinary_game_layer_capital_event_CapitalEventHandlerFactory;
static import org_allbinary_game_layer_geographic_map_LayerPartialCellPositionsUtil;
static import org_allbinary_game_layer_special_SpecialDownGameInputProcessor;
static import org_allbinary_game_layer_special_SpecialFireGameInputProcessor;
static import org_allbinary_game_layer_special_SpecialLeftGameInputProcessor;
static import org_allbinary_game_layer_special_SpecialRightGameInputProcessor;
static import org_allbinary_game_layer_special_SpecialUpGameInputProcessor;
static import org_allbinary_game_layer_waypoint_MultipassNoCacheWaypoint;
static import org_allbinary_game_layer_waypoint_NoCacheWaypoint;
static import org_allbinary_game_layer_waypoint_WaypointBase;
static import org_allbinary_game_layer_waypoint_event_WaypointEventHandlerFactory;
static import org_allbinary_game_multiplayer_layer_RemoteInfo;
static import org_allbinary_game_part_weapon_BasicWeaponPart;
static import org_allbinary_game_part_weapon_SalvoInterface;
static import org_allbinary_game_physics_velocity_VelocityProperties;
static import org_allbinary_game_tracking_TrackingEvent;
static import org_allbinary_game_tracking_TrackingEventHandler;
static import org_allbinary_game_tracking_TrackingEventListenerInterface;
static import org_allbinary_graphics_CellPositionFactory;
static import org_allbinary_graphics_GPoint;
static import org_allbinary_graphics_Rectangle;
static import org_allbinary_graphics_color_BasicColorFactory;
static import org_allbinary_graphics_paint_NullPaintable;
static import org_allbinary_graphics_paint_Paintable;
static import org_allbinary_layer_AllBinaryLayer;
static import org_allbinary_layer_AllBinaryLayerManager;
static import org_allbinary_layer_Layer;
static import org_allbinary_layer_LayerInterfaceFactoryInterface;
static import org_allbinary_logic_StdUtil;
static import org_allbinary_logic_math_BasicDecimal;
static import org_allbinary_logic_math_SmallIntegerSingletonFactory;
static import org_allbinary_math_AngleFactory;
static import org_allbinary_math_AngleInfo;
static import org_allbinary_math_FrameUtil;
static import org_allbinary_math_LayerDistanceUtil;
static import org_allbinary_math_NamedAngle;
static import org_allbinary_media_audio_AttackSound;
static import org_allbinary_media_audio_SecondaryPlayerQueueFactory;
static import org_allbinary_media_audio_Sound;
static import org_allbinary_media_graphics_geography_map_BasicGeographicMap;
static import org_allbinary_media_graphics_geography_map_BasicGeographicMapCellPositionFactory;
static import org_allbinary_media_graphics_geography_map_GeographicMapCellHistory;
static import org_allbinary_media_graphics_geography_map_GeographicMapCellPosition;
static import org_allbinary_media_graphics_geography_map_GeographicMapCompositeInterface;
static import org_allbinary_media_graphics_geography_map_SimpleGeographicMapCellPositionFactory;
static import org_allbinary_media_graphics_geography_map_drop_DropCellPositionHistory;
static import org_allbinary_media_graphics_geography_map_racetrack_RaceTrackGeographicMap;
static import org_allbinary_string_CommonPhoneStrings;
static import org_allbinary_util_ABHashtable;
static import org_allbinary_util_BasicArrayList;
static import org_allbinary_util_BasicArrayListD;
static import org_allbinary_util_BasicArrayListS;
static import org_allbinary_view_ViewPositionBase;
static import org_allbinary_game_layer_unit_CollidableUnitBehavior;
static import org_allbinary_game_layer_unit_UnitWaypointBehavior2;
static import org_allbinary_game_layer_unit_UnitWaypointBehavior;

class UnitLayer : org_allbinary_game_layer_AdvancedRTSGameLayer.AdvancedRTSGameLayer, org_allbinary_game_layer_building_event_BuildingEventListenerInterface.BuildingEventListenerInterface, org_allbinary_game_tracking_TrackingEventListenerInterface.TrackingEventListenerInterface
{
    alias Canvas = javax_microedition_lcdui_Canvas.Canvas;
    alias Graphics = javax_microedition_lcdui_Graphics.Graphics;
    alias J2MEUtil = org_allbinary_J2MEUtil.J2MEUtil;
    alias ExplosionBasicSound = org_allbinary_ag_weapon_media_audio_ExplosionBasicSound.ExplosionBasicSound;
    alias Animation = org_allbinary_animation_Animation.Animation;
    alias AnimationInterfaceFactoryInterface = org_allbinary_animation_AnimationInterfaceFactoryInterface.AnimationInterfaceFactoryInterface;
    alias FeaturedAnimationInterfaceFactoryInterfaceFactory = org_allbinary_animation_FeaturedAnimationInterfaceFactoryInterfaceFactory.FeaturedAnimationInterfaceFactoryInterfaceFactory;
    alias IndexedAnimation = org_allbinary_animation_IndexedAnimation.IndexedAnimation;
    alias NullAnimationFactory = org_allbinary_animation_NullAnimationFactory.NullAnimationFactory;
    alias NullIndexedAnimationFactory = org_allbinary_animation_NullIndexedAnimationFactory.NullIndexedAnimationFactory;
    alias ProceduralAnimationInterfaceFactoryInterface = org_allbinary_animation_ProceduralAnimationInterfaceFactoryInterface.ProceduralAnimationInterfaceFactoryInterface;
    alias RotationAnimation = org_allbinary_animation_RotationAnimation.RotationAnimation;
    alias CaptionAnimationHelper = org_allbinary_animation_caption_CaptionAnimationHelper.CaptionAnimationHelper;
    alias CaptionAnimationHelperBase = org_allbinary_animation_caption_CaptionAnimationHelperBase.CaptionAnimationHelperBase;
    alias AdjustedCircleAnimation = org_allbinary_animation_vector_AdjustedCircleAnimation.AdjustedCircleAnimation;
    alias Direction = org_allbinary_direction_Direction.Direction;
    alias DamageFloaters = org_allbinary_game_combat_damage_DamageFloaters.DamageFloaters;
    alias PtsDamageFloaters = org_allbinary_game_combat_damage_PtsDamageFloaters.PtsDamageFloaters;
    alias WeaponProperties = org_allbinary_game_combat_weapon_WeaponProperties.WeaponProperties;
    alias Features = org_allbinary_game_configuration_feature_Features.Features;
    alias GameFeatureFactory = org_allbinary_game_configuration_feature_GameFeatureFactory.GameFeatureFactory;
    alias BasicHudFactory = org_allbinary_game_graphics_hud_BasicHudFactory.BasicHudFactory;
    alias Health = org_allbinary_game_health_Health.Health;
    alias HealthBar = org_allbinary_game_health_HealthBar.HealthBar;
    alias HealthBarTwodAnimation = org_allbinary_game_health_HealthBarTwodAnimation.HealthBarTwodAnimation;
    alias Group = org_allbinary_game_identification_Group.Group;
    alias GroupCommonFactory = org_allbinary_game_identification_GroupCommonFactory.GroupCommonFactory;
    alias GameKeyEvent = org_allbinary_game_input_event_GameKeyEvent.GameKeyEvent;
    alias GameKeyEventFactory = org_allbinary_game_input_event_GameKeyEventFactory.GameKeyEventFactory;
    alias GameKeyEventUtil = org_allbinary_game_input_event_GameKeyEventUtil.GameKeyEventUtil;
    alias VisibleCellPositionsSingleton = org_allbinary_game_input_form_VisibleCellPositionsSingleton.VisibleCellPositionsSingleton;
    alias WaypointRTSFormInput = org_allbinary_game_input_form_WaypointRTSFormInput.WaypointRTSFormInput;
    alias AdvancedRTSGameLayer = org_allbinary_game_layer_AdvancedRTSGameLayer.AdvancedRTSGameLayer;
    alias AdvancedRTSProperties = org_allbinary_game_layer_AdvancedRTSProperties.AdvancedRTSProperties;
    alias AllBinaryGameLayerManager = org_allbinary_game_layer_AllBinaryGameLayerManager.AllBinaryGameLayerManager;
    alias AllBinaryTiledLayer = org_allbinary_game_layer_AllBinaryTiledLayer.AllBinaryTiledLayer;
    alias LayerCaptionResources = org_allbinary_game_layer_LayerCaptionResources.LayerCaptionResources;
    alias LinePathRelativeAnimation = org_allbinary_game_layer_LinePathRelativeAnimation.LinePathRelativeAnimation;
    alias PathAnimation = org_allbinary_game_layer_PathAnimation.PathAnimation;
    alias PathFindingLayerInterface = org_allbinary_game_layer_PathFindingLayerInterface.PathFindingLayerInterface;
    alias RTSLayer2LogHelper = org_allbinary_game_layer_RTSLayer2LogHelper.RTSLayer2LogHelper;
    alias RTSLayer2SelectedLogHelper = org_allbinary_game_layer_RTSLayer2SelectedLogHelper.RTSLayer2SelectedLogHelper;
    alias RTSLayerEvent = org_allbinary_game_layer_RTSLayerEvent.RTSLayerEvent;
    alias RTSLayerHudPaintable = org_allbinary_game_layer_RTSLayerHudPaintable.RTSLayerHudPaintable;
    alias RTSLayerLogHelper = org_allbinary_game_layer_RTSLayerLogHelper.RTSLayerLogHelper;
    alias RTSLayerSelectedLogHelper = org_allbinary_game_layer_RTSLayerSelectedLogHelper.RTSLayerSelectedLogHelper;
    alias RTSPlayerLayerInterface = org_allbinary_game_layer_RTSPlayerLayerInterface.RTSPlayerLayerInterface;
    alias SelectionHudPaintable = org_allbinary_game_layer_SelectionHudPaintable.SelectionHudPaintable;
    alias SensorActionFactory = org_allbinary_game_layer_SensorActionFactory.SensorActionFactory;
    alias SteeringVisitor = org_allbinary_game_layer_SteeringVisitor.SteeringVisitor;
    alias TiledLayerUtil = org_allbinary_game_layer_TiledLayerUtil.TiledLayerUtil;
    alias VehicleFrictionProperties = org_allbinary_game_layer_VehicleFrictionProperties.VehicleFrictionProperties;
    alias VehicleProperties = org_allbinary_game_layer_VehicleProperties.VehicleProperties;
    alias WaypointBehaviorBase = org_allbinary_game_layer_WaypointBehaviorBase.WaypointBehaviorBase;
    alias BuildingLayer = org_allbinary_game_layer_building_BuildingLayer.BuildingLayer;
    alias BuildingEventHandler = org_allbinary_game_layer_building_event_BuildingEventHandler.BuildingEventHandler;
    alias BuildingEventListenerInterface = org_allbinary_game_layer_building_event_BuildingEventListenerInterface.BuildingEventListenerInterface;
    alias CapitalEvent = org_allbinary_game_layer_capital_event_CapitalEvent.CapitalEvent;
    alias CapitalEventHandlerFactory = org_allbinary_game_layer_capital_event_CapitalEventHandlerFactory.CapitalEventHandlerFactory;
    alias LayerPartialCellPositionsUtil = org_allbinary_game_layer_geographic_map_LayerPartialCellPositionsUtil.LayerPartialCellPositionsUtil;
    alias SpecialDownGameInputProcessor = org_allbinary_game_layer_special_SpecialDownGameInputProcessor.SpecialDownGameInputProcessor;
    alias SpecialFireGameInputProcessor = org_allbinary_game_layer_special_SpecialFireGameInputProcessor.SpecialFireGameInputProcessor;
    alias SpecialLeftGameInputProcessor = org_allbinary_game_layer_special_SpecialLeftGameInputProcessor.SpecialLeftGameInputProcessor;
    alias SpecialRightGameInputProcessor = org_allbinary_game_layer_special_SpecialRightGameInputProcessor.SpecialRightGameInputProcessor;
    alias SpecialUpGameInputProcessor = org_allbinary_game_layer_special_SpecialUpGameInputProcessor.SpecialUpGameInputProcessor;
    alias MultipassNoCacheWaypoint = org_allbinary_game_layer_waypoint_MultipassNoCacheWaypoint.MultipassNoCacheWaypoint;
    alias NoCacheWaypoint = org_allbinary_game_layer_waypoint_NoCacheWaypoint.NoCacheWaypoint;
    alias WaypointBase = org_allbinary_game_layer_waypoint_WaypointBase.WaypointBase;
    alias WaypointEventHandlerFactory = org_allbinary_game_layer_waypoint_event_WaypointEventHandlerFactory.WaypointEventHandlerFactory;
    alias RemoteInfo = org_allbinary_game_multiplayer_layer_RemoteInfo.RemoteInfo;
    alias BasicWeaponPart = org_allbinary_game_part_weapon_BasicWeaponPart.BasicWeaponPart;
    alias SalvoInterface = org_allbinary_game_part_weapon_SalvoInterface.SalvoInterface;
    alias VelocityProperties = org_allbinary_game_physics_velocity_VelocityProperties.VelocityProperties;
    alias TrackingEvent = org_allbinary_game_tracking_TrackingEvent.TrackingEvent;
    alias TrackingEventHandler = org_allbinary_game_tracking_TrackingEventHandler.TrackingEventHandler;
    alias TrackingEventListenerInterface = org_allbinary_game_tracking_TrackingEventListenerInterface.TrackingEventListenerInterface;
    alias CellPositionFactory = org_allbinary_graphics_CellPositionFactory.CellPositionFactory;
    alias GPoint = org_allbinary_graphics_GPoint.GPoint;
    alias Rectangle = org_allbinary_graphics_Rectangle.Rectangle;
    alias BasicColorFactory = org_allbinary_graphics_color_BasicColorFactory.BasicColorFactory;
    alias NullPaintable = org_allbinary_graphics_paint_NullPaintable.NullPaintable;
    alias Paintable = org_allbinary_graphics_paint_Paintable.Paintable;
    alias AllBinaryLayer = org_allbinary_layer_AllBinaryLayer.AllBinaryLayer;
    alias AllBinaryLayerManager = org_allbinary_layer_AllBinaryLayerManager.AllBinaryLayerManager;
    alias Layer = org_allbinary_layer_Layer.Layer;
    alias LayerInterfaceFactoryInterface = org_allbinary_layer_LayerInterfaceFactoryInterface.LayerInterfaceFactoryInterface;
    alias StdUtil = org_allbinary_logic_StdUtil.StdUtil;
    alias BasicDecimal = org_allbinary_logic_math_BasicDecimal.BasicDecimal;
    alias SmallIntegerSingletonFactory = org_allbinary_logic_math_SmallIntegerSingletonFactory.SmallIntegerSingletonFactory;
    alias AngleFactory = org_allbinary_math_AngleFactory.AngleFactory;
    alias AngleInfo = org_allbinary_math_AngleInfo.AngleInfo;
    alias FrameUtil = org_allbinary_math_FrameUtil.FrameUtil;
    alias LayerDistanceUtil = org_allbinary_math_LayerDistanceUtil.LayerDistanceUtil;
    alias NamedAngle = org_allbinary_math_NamedAngle.NamedAngle;
    alias AttackSound = org_allbinary_media_audio_AttackSound.AttackSound;
    alias SecondaryPlayerQueueFactory = org_allbinary_media_audio_SecondaryPlayerQueueFactory.SecondaryPlayerQueueFactory;
    alias Sound = org_allbinary_media_audio_Sound.Sound;
    alias BasicGeographicMap = org_allbinary_media_graphics_geography_map_BasicGeographicMap.BasicGeographicMap;
    alias BasicGeographicMapCellPositionFactory = org_allbinary_media_graphics_geography_map_BasicGeographicMapCellPositionFactory.BasicGeographicMapCellPositionFactory;
    alias GeographicMapCellHistory = org_allbinary_media_graphics_geography_map_GeographicMapCellHistory.GeographicMapCellHistory;
    alias GeographicMapCellPosition = org_allbinary_media_graphics_geography_map_GeographicMapCellPosition.GeographicMapCellPosition;
    alias GeographicMapCompositeInterface = org_allbinary_media_graphics_geography_map_GeographicMapCompositeInterface.GeographicMapCompositeInterface;
    alias SimpleGeographicMapCellPositionFactory = org_allbinary_media_graphics_geography_map_SimpleGeographicMapCellPositionFactory.SimpleGeographicMapCellPositionFactory;
    alias DropCellPositionHistory = org_allbinary_media_graphics_geography_map_drop_DropCellPositionHistory.DropCellPositionHistory;
    alias RaceTrackGeographicMap = org_allbinary_media_graphics_geography_map_racetrack_RaceTrackGeographicMap.RaceTrackGeographicMap;
    alias CommonPhoneStrings = org_allbinary_string_CommonPhoneStrings.CommonPhoneStrings;
    alias ABHashtable = org_allbinary_util_ABHashtable.ABHashtable;
    alias BasicArrayList = org_allbinary_util_BasicArrayList.BasicArrayList;
    alias BasicArrayListD = org_allbinary_util_BasicArrayListD.BasicArrayListD;
    alias BasicArrayListS = org_allbinary_util_BasicArrayListS.BasicArrayListS;
    alias ViewPositionBase = org_allbinary_view_ViewPositionBase.ViewPositionBase;
    alias CollidableUnitBehavior = org_allbinary_game_layer_unit_CollidableUnitBehavior.CollidableUnitBehavior;
    alias UnitWaypointBehavior2 = org_allbinary_game_layer_unit_UnitWaypointBehavior2.UnitWaypointBehavior2;
    alias UnitWaypointBehavior = org_allbinary_game_layer_unit_UnitWaypointBehavior.UnitWaypointBehavior;
    private BasicColorFactory basicColorFactory;
    private GroupCommonFactory groupCommonFactory;
    private LayerPartialCellPositionsUtil layerPartialCellPositionsUtil;
    private LayerDistanceUtil layerDistanceUtil;
    private AngleFactory angleFactory;
    private CellPositionFactory cellPositionFactory;
    private short maxResourceLoad;
    private VehicleProperties vehicleProperties;
    BasicDecimal accelerationBasicDecimal;
    BasicDecimal decelerationBasicDecimal;
    private TrackingEvent trackingEvent;
    private DamageFloaters damageFloaters;
    private Paintable damageFloatersPaintableInterface;
    private Paintable healthBar;
    private Sound moveSoundInterface;
    private RotationAnimation initResourceAnimation;
    private IndexedAnimation resourceAnimation;
    private PathAnimation initPathAnimation;
    private Animation pathAnimation;
    private CaptionAnimationHelperBase captionAnimationHelper;
    private RotationAnimation decalAnimation;
    private LayerInterfaceFactoryInterface waypointLayerInterfaceFactoryInterface;
    private int resourceLoad = 0;
    private int weaponRange;
    RTSLayerLogHelper rtsLogHelper;
    RotationAnimation rotationAnimationInterfaceP;
    private NamedAngle movementAngle;
    private GeographicMapCellPosition steeringInsideGeographicMapCellPosition;
    private BasicArrayList sensorGeographicMapCellPositionList;
    private CapitalEvent CAPITAL_EVENT;
    private static __gshared BasicArrayList jcell_partialPositionList;
    private static ref BasicArrayList partialPositionList() { jclinit(); return jcell_partialPositionList; }
    enum int SENSOR_RANGE_MULTIPLIER = 6;
    enum string MOVE = "Moving";
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_partialPositionList = new BasicArrayListS(4);
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_UnitLayer()
{
    this.basicColorFactory = BasicColorFactory.getInstance();
    this.groupCommonFactory = GroupCommonFactory.getInstance();
    this.layerPartialCellPositionsUtil = LayerPartialCellPositionsUtil.getInstance();
    this.layerDistanceUtil = LayerDistanceUtil.getInstance();
    this.angleFactory = AngleFactory.getInstance();
    this.cellPositionFactory = CellPositionFactory.getInstance();
    this.accelerationBasicDecimal = new BasicDecimal(1600);
    this.decelerationBasicDecimal = new BasicDecimal(-1000);
    this.resourceAnimation = jcast!(IndexedAnimation)(NullIndexedAnimationFactory.getFactoryInstance().getInstance(0));
    this.pathAnimation = NullAnimationFactory.getFactoryInstance().getInstance(0);
    this.captionAnimationHelper = new CaptionAnimationHelper(FeaturedAnimationInterfaceFactoryInterfaceFactory.getInstance().get(LayerCaptionResources.getInstance().RESOURCE).getInstance(0), -23, -25, 6, 0);
    this.rtsLogHelper = RTSLayerLogHelper.getInstance();
    this.movementAngle = this.angleFactory.NOT_ANGLE;
    this.steeringInsideGeographicMapCellPosition = SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION;
    this.sensorGeographicMapCellPositionList = new BasicArrayListD();
    this.CAPITAL_EVENT = new CapitalEvent(this);
}
    static if (__traits(hasMember, org_allbinary_game_layer_AdvancedRTSGameLayer.AdvancedRTSGameLayer, "setAllBinaryGameLayerManager") && __traits(getOverloads, org_allbinary_game_layer_AdvancedRTSGameLayer.AdvancedRTSGameLayer, "setAllBinaryGameLayerManager").length > 0) alias setAllBinaryGameLayerManager = org_allbinary_game_layer_AdvancedRTSGameLayer.AdvancedRTSGameLayer.setAllBinaryGameLayerManager;
    static if (__traits(hasMember, org_allbinary_game_layer_AdvancedRTSGameLayer.AdvancedRTSGameLayer, "updateWaypointBehavior") && __traits(getOverloads, org_allbinary_game_layer_AdvancedRTSGameLayer.AdvancedRTSGameLayer, "updateWaypointBehavior").length > 0) alias updateWaypointBehavior = org_allbinary_game_layer_AdvancedRTSGameLayer.AdvancedRTSGameLayer.updateWaypointBehavior;
    static if (__traits(hasMember, org_allbinary_game_layer_AdvancedRTSGameLayer.AdvancedRTSGameLayer, "construct") && __traits(getOverloads, org_allbinary_game_layer_AdvancedRTSGameLayer.AdvancedRTSGameLayer, "construct").length > 0) alias construct = org_allbinary_game_layer_AdvancedRTSGameLayer.AdvancedRTSGameLayer.construct;
    static if (__traits(hasMember, org_allbinary_game_layer_AdvancedRTSGameLayer.AdvancedRTSGameLayer, "select") && __traits(getOverloads, org_allbinary_game_layer_AdvancedRTSGameLayer.AdvancedRTSGameLayer, "select").length > 0) alias select = org_allbinary_game_layer_AdvancedRTSGameLayer.AdvancedRTSGameLayer.select;
    static if (__traits(hasMember, org_allbinary_game_layer_AdvancedRTSGameLayer.AdvancedRTSGameLayer, "deselect") && __traits(getOverloads, org_allbinary_game_layer_AdvancedRTSGameLayer.AdvancedRTSGameLayer, "deselect").length > 0) alias deselect = org_allbinary_game_layer_AdvancedRTSGameLayer.AdvancedRTSGameLayer.deselect;
    static if (__traits(hasMember, org_allbinary_game_layer_AdvancedRTSGameLayer.AdvancedRTSGameLayer, "setSelected") && __traits(getOverloads, org_allbinary_game_layer_AdvancedRTSGameLayer.AdvancedRTSGameLayer, "setSelected").length > 0) alias setSelected = org_allbinary_game_layer_AdvancedRTSGameLayer.AdvancedRTSGameLayer.setSelected;
    static if (__traits(hasMember, org_allbinary_game_layer_AdvancedRTSGameLayer.AdvancedRTSGameLayer, "setClosestGeographicMapCellHistory") && __traits(getOverloads, org_allbinary_game_layer_AdvancedRTSGameLayer.AdvancedRTSGameLayer, "setClosestGeographicMapCellHistory").length > 0) alias setClosestGeographicMapCellHistory = org_allbinary_game_layer_AdvancedRTSGameLayer.AdvancedRTSGameLayer.setClosestGeographicMapCellHistory;
    static if (__traits(hasMember, org_allbinary_game_layer_AdvancedRTSGameLayer.AdvancedRTSGameLayer, "init_") && __traits(getOverloads, org_allbinary_game_layer_AdvancedRTSGameLayer.AdvancedRTSGameLayer, "init_").length > 0) alias init_ = org_allbinary_game_layer_AdvancedRTSGameLayer.AdvancedRTSGameLayer.init_;
    static if (__traits(hasMember, org_allbinary_game_layer_AdvancedRTSGameLayer.AdvancedRTSGameLayer, "onMovement") && __traits(getOverloads, org_allbinary_game_layer_AdvancedRTSGameLayer.AdvancedRTSGameLayer, "onMovement").length > 0) alias onMovement = org_allbinary_game_layer_AdvancedRTSGameLayer.AdvancedRTSGameLayer.onMovement;
    static if (__traits(hasMember, org_allbinary_game_layer_AdvancedRTSGameLayer.AdvancedRTSGameLayer, "onMovementFound") && __traits(getOverloads, org_allbinary_game_layer_AdvancedRTSGameLayer.AdvancedRTSGameLayer, "onMovementFound").length > 0) alias onMovementFound = org_allbinary_game_layer_AdvancedRTSGameLayer.AdvancedRTSGameLayer.onMovementFound;
    static if (__traits(hasMember, org_allbinary_game_layer_AdvancedRTSGameLayer.AdvancedRTSGameLayer, "processBuiltTick") && __traits(getOverloads, org_allbinary_game_layer_AdvancedRTSGameLayer.AdvancedRTSGameLayer, "processBuiltTick").length > 0) alias processBuiltTick = org_allbinary_game_layer_AdvancedRTSGameLayer.AdvancedRTSGameLayer.processBuiltTick;
    static if (__traits(hasMember, org_allbinary_game_layer_AdvancedRTSGameLayer.AdvancedRTSGameLayer, "teleportTo") && __traits(getOverloads, org_allbinary_game_layer_AdvancedRTSGameLayer.AdvancedRTSGameLayer, "teleportTo").length > 0) alias teleportTo = org_allbinary_game_layer_AdvancedRTSGameLayer.AdvancedRTSGameLayer.teleportTo;
    static if (__traits(hasMember, org_allbinary_game_layer_AdvancedRTSGameLayer.AdvancedRTSGameLayer, "getCurrentGeographicMapCellPosition") && __traits(getOverloads, org_allbinary_game_layer_AdvancedRTSGameLayer.AdvancedRTSGameLayer, "getCurrentGeographicMapCellPosition").length > 0) alias getCurrentGeographicMapCellPosition = org_allbinary_game_layer_AdvancedRTSGameLayer.AdvancedRTSGameLayer.getCurrentGeographicMapCellPosition;
    static if (__traits(hasMember, org_allbinary_game_layer_AdvancedRTSGameLayer.AdvancedRTSGameLayer, "fire") && __traits(getOverloads, org_allbinary_game_layer_AdvancedRTSGameLayer.AdvancedRTSGameLayer, "fire").length > 0) alias fire = org_allbinary_game_layer_AdvancedRTSGameLayer.AdvancedRTSGameLayer.fire;
    static if (__traits(hasMember, org_allbinary_game_layer_AdvancedRTSGameLayer.AdvancedRTSGameLayer, "left") && __traits(getOverloads, org_allbinary_game_layer_AdvancedRTSGameLayer.AdvancedRTSGameLayer, "left").length > 0) alias left = org_allbinary_game_layer_AdvancedRTSGameLayer.AdvancedRTSGameLayer.left;
    static if (__traits(hasMember, org_allbinary_game_layer_AdvancedRTSGameLayer.AdvancedRTSGameLayer, "right") && __traits(getOverloads, org_allbinary_game_layer_AdvancedRTSGameLayer.AdvancedRTSGameLayer, "right").length > 0) alias right = org_allbinary_game_layer_AdvancedRTSGameLayer.AdvancedRTSGameLayer.right;
    static if (__traits(hasMember, org_allbinary_game_layer_AdvancedRTSGameLayer.AdvancedRTSGameLayer, "down") && __traits(getOverloads, org_allbinary_game_layer_AdvancedRTSGameLayer.AdvancedRTSGameLayer, "down").length > 0) alias down = org_allbinary_game_layer_AdvancedRTSGameLayer.AdvancedRTSGameLayer.down;
    static if (__traits(hasMember, org_allbinary_game_layer_AdvancedRTSGameLayer.AdvancedRTSGameLayer, "up") && __traits(getOverloads, org_allbinary_game_layer_AdvancedRTSGameLayer.AdvancedRTSGameLayer, "up").length > 0) alias up = org_allbinary_game_layer_AdvancedRTSGameLayer.AdvancedRTSGameLayer.up;
    static if (__traits(hasMember, org_allbinary_game_layer_AdvancedRTSGameLayer.AdvancedRTSGameLayer, "initInputProcessors") && __traits(getOverloads, org_allbinary_game_layer_AdvancedRTSGameLayer.AdvancedRTSGameLayer, "initInputProcessors").length > 0) alias initInputProcessors = org_allbinary_game_layer_AdvancedRTSGameLayer.AdvancedRTSGameLayer.initInputProcessors;
    static if (__traits(hasMember, org_allbinary_game_layer_AdvancedRTSGameLayer.AdvancedRTSGameLayer, "processInput") && __traits(getOverloads, org_allbinary_game_layer_AdvancedRTSGameLayer.AdvancedRTSGameLayer, "processInput").length > 0) alias processInput = org_allbinary_game_layer_AdvancedRTSGameLayer.AdvancedRTSGameLayer.processInput;
    static if (__traits(hasMember, org_allbinary_game_layer_AdvancedRTSGameLayer.AdvancedRTSGameLayer, "downgrade") && __traits(getOverloads, org_allbinary_game_layer_AdvancedRTSGameLayer.AdvancedRTSGameLayer, "downgrade").length > 0) alias downgrade = org_allbinary_game_layer_AdvancedRTSGameLayer.AdvancedRTSGameLayer.downgrade;
    static if (__traits(hasMember, org_allbinary_game_layer_AdvancedRTSGameLayer.AdvancedRTSGameLayer, "upgrade") && __traits(getOverloads, org_allbinary_game_layer_AdvancedRTSGameLayer.AdvancedRTSGameLayer, "upgrade").length > 0) alias upgrade = org_allbinary_game_layer_AdvancedRTSGameLayer.AdvancedRTSGameLayer.upgrade;
    static if (__traits(hasMember, org_allbinary_game_layer_AdvancedRTSGameLayer.AdvancedRTSGameLayer, "trackTo") && __traits(getOverloads, org_allbinary_game_layer_AdvancedRTSGameLayer.AdvancedRTSGameLayer, "trackTo").length > 0) alias trackTo = org_allbinary_game_layer_AdvancedRTSGameLayer.AdvancedRTSGameLayer.trackTo;
    static if (__traits(hasMember, org_allbinary_game_layer_AdvancedRTSGameLayer.AdvancedRTSGameLayer, "trackToDXY") && __traits(getOverloads, org_allbinary_game_layer_AdvancedRTSGameLayer.AdvancedRTSGameLayer, "trackToDXY").length > 0) alias trackToDXY = org_allbinary_game_layer_AdvancedRTSGameLayer.AdvancedRTSGameLayer.trackToDXY;
    static if (__traits(hasMember, org_allbinary_game_layer_AdvancedRTSGameLayer.AdvancedRTSGameLayer, "move") && __traits(getOverloads, org_allbinary_game_layer_AdvancedRTSGameLayer.AdvancedRTSGameLayer, "move").length > 0) alias move = org_allbinary_game_layer_AdvancedRTSGameLayer.AdvancedRTSGameLayer.move;
    static if (__traits(hasMember, org_allbinary_game_layer_AdvancedRTSGameLayer.AdvancedRTSGameLayer, "allStop") && __traits(getOverloads, org_allbinary_game_layer_AdvancedRTSGameLayer.AdvancedRTSGameLayer, "allStop").length > 0) alias allStop = org_allbinary_game_layer_AdvancedRTSGameLayer.AdvancedRTSGameLayer.allStop;
    static if (__traits(hasMember, org_allbinary_game_layer_AdvancedRTSGameLayer.AdvancedRTSGameLayer, "paint") && __traits(getOverloads, org_allbinary_game_layer_AdvancedRTSGameLayer.AdvancedRTSGameLayer, "paint").length > 0) alias paint = org_allbinary_game_layer_AdvancedRTSGameLayer.AdvancedRTSGameLayer.paint;
    static if (__traits(hasMember, org_allbinary_game_layer_AdvancedRTSGameLayer.AdvancedRTSGameLayer, "damage") && __traits(getOverloads, org_allbinary_game_layer_AdvancedRTSGameLayer.AdvancedRTSGameLayer, "damage").length > 0) alias damage = org_allbinary_game_layer_AdvancedRTSGameLayer.AdvancedRTSGameLayer.damage;
    static if (__traits(hasMember, org_allbinary_game_layer_AdvancedRTSGameLayer.AdvancedRTSGameLayer, "getDamage") && __traits(getOverloads, org_allbinary_game_layer_AdvancedRTSGameLayer.AdvancedRTSGameLayer, "getDamage").length > 0) alias getDamage = org_allbinary_game_layer_AdvancedRTSGameLayer.AdvancedRTSGameLayer.getDamage;
    static if (__traits(hasMember, org_allbinary_game_layer_AdvancedRTSGameLayer.AdvancedRTSGameLayer, "setDestroyed") && __traits(getOverloads, org_allbinary_game_layer_AdvancedRTSGameLayer.AdvancedRTSGameLayer, "setDestroyed").length > 0) alias setDestroyed = org_allbinary_game_layer_AdvancedRTSGameLayer.AdvancedRTSGameLayer.setDestroyed;
    static if (__traits(hasMember, org_allbinary_game_layer_AdvancedRTSGameLayer.AdvancedRTSGameLayer, "setLoad") && __traits(getOverloads, org_allbinary_game_layer_AdvancedRTSGameLayer.AdvancedRTSGameLayer, "setLoad").length > 0) alias setLoad = org_allbinary_game_layer_AdvancedRTSGameLayer.AdvancedRTSGameLayer.setLoad;
    static if (__traits(hasMember, org_allbinary_game_layer_AdvancedRTSGameLayer.AdvancedRTSGameLayer, "handleCost") && __traits(getOverloads, org_allbinary_game_layer_AdvancedRTSGameLayer.AdvancedRTSGameLayer, "handleCost").length > 0) alias handleCost = org_allbinary_game_layer_AdvancedRTSGameLayer.AdvancedRTSGameLayer.handleCost;
    static if (__traits(hasMember, org_allbinary_game_layer_AdvancedRTSGameLayer.AdvancedRTSGameLayer, "createHudPaintable") && __traits(getOverloads, org_allbinary_game_layer_AdvancedRTSGameLayer.AdvancedRTSGameLayer, "createHudPaintable").length > 0) alias createHudPaintable = org_allbinary_game_layer_AdvancedRTSGameLayer.AdvancedRTSGameLayer.createHudPaintable;
    static if (__traits(hasMember, org_allbinary_game_layer_AdvancedRTSGameLayer.AdvancedRTSGameLayer, "getHudPaintable") && __traits(getOverloads, org_allbinary_game_layer_AdvancedRTSGameLayer.AdvancedRTSGameLayer, "getHudPaintable").length > 0) alias getHudPaintable = org_allbinary_game_layer_AdvancedRTSGameLayer.AdvancedRTSGameLayer.getHudPaintable;
    static if (__traits(hasMember, org_allbinary_game_layer_AdvancedRTSGameLayer.AdvancedRTSGameLayer, "getType") && __traits(getOverloads, org_allbinary_game_layer_AdvancedRTSGameLayer.AdvancedRTSGameLayer, "getType").length > 0) alias getType = org_allbinary_game_layer_AdvancedRTSGameLayer.AdvancedRTSGameLayer.getType;
    static if (__traits(hasMember, org_allbinary_game_layer_AdvancedRTSGameLayer.AdvancedRTSGameLayer, "getTrackingEvent") && __traits(getOverloads, org_allbinary_game_layer_AdvancedRTSGameLayer.AdvancedRTSGameLayer, "getTrackingEvent").length > 0) alias getTrackingEvent = org_allbinary_game_layer_AdvancedRTSGameLayer.AdvancedRTSGameLayer.getTrackingEvent;
    static if (__traits(hasMember, org_allbinary_game_layer_AdvancedRTSGameLayer.AdvancedRTSGameLayer, "getCaptionAnimationHelper") && __traits(getOverloads, org_allbinary_game_layer_AdvancedRTSGameLayer.AdvancedRTSGameLayer, "getCaptionAnimationHelper").length > 0) alias getCaptionAnimationHelper = org_allbinary_game_layer_AdvancedRTSGameLayer.AdvancedRTSGameLayer.getCaptionAnimationHelper;
    static if (__traits(hasMember, org_allbinary_game_layer_AdvancedRTSGameLayer.AdvancedRTSGameLayer, "isSelfUpgradeable") && __traits(getOverloads, org_allbinary_game_layer_AdvancedRTSGameLayer.AdvancedRTSGameLayer, "isSelfUpgradeable").length > 0) alias isSelfUpgradeable = org_allbinary_game_layer_AdvancedRTSGameLayer.AdvancedRTSGameLayer.isSelfUpgradeable;
    

    this(RemoteInfo remoteInfo, PathFindingLayerInterface parentLayer, AdvancedRTSProperties advancedRTSProperties, Group[] groupInterface, string rootName, string name, VehicleProperties vehicleProperties, Health healthInterface, Integer maxResourceLoad, Sound moveSoundInterface, LayerInterfaceFactoryInterface waypointLayerInterfaceFactoryInterface, AnimationInterfaceFactoryInterface animationInterfaceFactoryInterface, AnimationInterfaceFactoryInterface emptyAnimationInterfaceFactoryInterface, AnimationInterfaceFactoryInterface baseAnimationInterfaceFactoryInterface, AnimationInterfaceFactoryInterface buildAnimationInterfaceFactoryInterface, AnimationInterfaceFactoryInterface verticleBuildAnimationInterfaceFactoryInterface, AnimationInterfaceFactoryInterface decalAnimationInterfaceFactoryInterface, AnimationInterfaceFactoryInterface resourceAnimationInterfaceFactoryInterface, ProceduralAnimationInterfaceFactoryInterface proceduralAnimationInterfaceFactoryInterface, Rectangle rectangle, Direction direction, int x, int y, int z, ViewPositionBase viewPosition)
    {
        super(remoteInfo, parentLayer, advancedRTSProperties, groupInterface, rootName, name, healthInterface, new WaypointRTSFormInput(groupInterface, true), animationInterfaceFactoryInterface, emptyAnimationInterfaceFactoryInterface, baseAnimationInterfaceFactoryInterface, buildAnimationInterfaceFactoryInterface, verticleBuildAnimationInterfaceFactoryInterface, proceduralAnimationInterfaceFactoryInterface, rectangle, x, y, viewPosition);
        this.jfields_UnitLayer();
        this.setCollidableInferface(new CollidableUnitBehavior(true));
        this.waypointLayerInterfaceFactoryInterface = waypointLayerInterfaceFactoryInterface;
        this.maxResourceLoad = maxResourceLoad.shortValue();
        this.moveSoundInterface = moveSoundInterface;
        if (Features.getInstance().isFeature(GameFeatureFactory.getInstance().DAMAGE_FLOATERS)) {
            this.damageFloaters = new PtsDamageFloaters(this);
            this.damageFloatersPaintableInterface = this.damageFloaters;
        } else {
            this.damageFloatersPaintableInterface = NullPaintable.getInstance();
            this.damageFloaters = new DamageFloaters();
        }
        if (Features.getInstance().isFeature(GameFeatureFactory.getInstance().HEALTH_BARS)) {
            this.healthBar = new HealthBar(this, this.getHealthInterface(), new HealthBarTwodAnimation(jcast!(AllBinaryLayer)(this), BasicHudFactory.getInstance().BOTTOMLEFT), -1);
        } else {
            this.healthBar = NullPaintable.getInstance();
        }
        this.decalAnimation = jcast!(RotationAnimation)(decalAnimationInterfaceFactoryInterface.getInstance(0));
        this.initResourceAnimation = jcast!(RotationAnimation)(resourceAnimationInterfaceFactoryInterface.getInstance(0));
        this.initResourceAnimation.setFrameByDirection(direction);
        this.decalAnimation.setFrameByDirection(direction);
        this.rotationAnimationInterfaceP = jcast!(RotationAnimation)(this.indexedButShouldBeRotationAnimationInterface);
        this.rotationAnimationInterfaceP.setFrameByDirection(direction);
        this.setMaxLevel(12);
        this.vehicleProperties = vehicleProperties;
        this.trackingEvent = new TrackingEvent(this);
        this.initPathAnimation = new PathAnimation(this, LinePathRelativeAnimation.getInstance());
    }
    

    override void setAllBinaryGameLayerManager(AllBinaryGameLayerManager allBinaryGameLayerManager)
    {
        super.setAllBinaryGameLayerManager(allBinaryGameLayerManager);
        this.initPathAnimation.setAllBinaryGameLayerManager(allBinaryGameLayerManager);
    }
    

    override void updateWaypointBehavior(BasicGeographicMap geographicMapInterface)
    {
        ABHashtable hashtable = StdUtil.getInstance().createHashtable();
        hashtable.put(this.groupCommonFactory.ID, this.getGroupInterface());
        hashtable.put(Layer.ID, this);
        hashtable.put(AllBinaryGameLayerManager.ID, this.allBinaryGameLayerManagerP);
        this.setWaypointBehavior(new UnitWaypointBehavior2(this, jcast!(AdvancedRTSGameLayer)(this.waypointLayerInterfaceFactoryInterface.getNextInstance(hashtable, this.x, this.y, this.z))));
        Features features = Features.getInstance();
        WaypointBase waypoint = (J2MEUtil.isHTML() ? new MultipassNoCacheWaypoint(this, AttackSound.getInstance()) : new NoCacheWaypoint(this, AttackSound.getInstance()));
        this.getWaypointBehavior().setWaypoint(waypoint);
        super.updateWaypointBehavior(geographicMapInterface);
        this.initRangeHack();
    }
    

    override void construct(RTSPlayerLayerInterface rtsPlayerLayerInterface)
    {
        super.construct(rtsPlayerLayerInterface);
        TrackingEventHandler.getInstance().addListenerInterface(this);
        WaypointEventHandlerFactory.getInstance(this.getGroupInterface()[0]).addListenerInterface(this.getUnitWaypointBehavior());
        BuildingEventHandler.getInstance().addListenerInterface(this);
        this.getUnitWaypointBehavior().setCurrentPathGeographicMapCellPosition(this.getCurrentGeographicMapCellPosition());
        this.updateSensorGeographicMapCellPositionList();
        this.getUnitWaypointBehavior().setLastPathGeographicMapCellPosition(this.getUnitWaypointBehavior().getCurrentPathGeographicMapCellPosition());
    }
    

    void updateSensorGeographicMapCellPositionList()
    {
        if (VisibleCellPositionsSingleton.getInstance().shouldProcess()) {
            GeographicMapCellPosition currentGeographicMapCellPosition = this.getCurrentGeographicMapCellPosition();
            this.sensorGeographicMapCellPositionList.clear();
            this.sensorGeographicMapCellPositionList.add(currentGeographicMapCellPosition);
            int sensorRange = this.weaponRange * UnitLayer.SENSOR_RANGE_MULTIPLIER;
            GeographicMapCompositeInterface geographicMapCompositeInterface = jcast!(GeographicMapCompositeInterface)(this.allBinaryGameLayerManagerP);
            BasicGeographicMap geographicMapInterface = geographicMapCompositeInterface.getGeographicMapInterface()[0];
            AllBinaryTiledLayer tiledLayer = geographicMapInterface.getAllBinaryTiledLayer();
            int totalCells = (sensorRange / tiledLayer.getCellHeight()) / 2;
            BasicGeographicMapCellPositionFactory geographicMapCellPositionFactory = geographicMapInterface.getGeographicMapCellPositionFactory();
            int column = currentGeographicMapCellPosition.getColumn();
            int row = currentGeographicMapCellPosition.getRow();
            int lastColumn = column + totalCells;
            int lastRow = row + totalCells;
            if (lastColumn > tiledLayer.getColumns()) {
                lastColumn = tiledLayer.getColumns();
            }
            if (lastRow > tiledLayer.getRows()) {
                lastRow = tiledLayer.getRows();
            }
            int firstColumn = column - totalCells;
            int firstRow = row - totalCells;
            if (firstColumn < 0) {
                firstColumn = 0;
            }
            if (firstRow < 0) {
                firstRow = 0;
            }
            for (int index = lastColumn - 1; index >= firstColumn; index--) {
                for (int index2 = lastRow - 1; index2 >= firstRow; index2--) {
                    GeographicMapCellPosition geographicMapCellPosition = geographicMapCellPositionFactory.getAt(index, index2);
                    if (!this.sensorGeographicMapCellPositionList.contains(geographicMapCellPosition)) {
                        this.sensorGeographicMapCellPositionList.add(geographicMapCellPosition);
                    }
                }
            }
        }
    }
    

    BasicArrayList getSensorGeographicMapCellPositionList()
    {
        return this.sensorGeographicMapCellPositionList;
    }
    

    override void select()
    {
        this.pathAnimation = this.initPathAnimation;
        super.select();
    }
    

    override void deselect()
    {
        this.pathAnimation = NullAnimationFactory.getFactoryInstance().getInstance(0);
        super.deselect();
    }
    

    override void setSelected(bool selected)
    {
        super.setSelected(selected);
        if (selected) {
            if (this.debug_) {
                this.rtsLogHelper = RTSLayerSelectedLogHelper.getInstance();
            }
            this.rtsLayer2LogHelper = RTSLayer2SelectedLogHelper.getInstance();
        } else {
            if (this.debug_) {
                this.rtsLogHelper = RTSLayerLogHelper.getInstance();
            }
            this.rtsLayer2LogHelper = RTSLayer2LogHelper.getInstance();
        }
    }
    

    override void setClosestGeographicMapCellHistory(BasicArrayList pathsList)
    {
        this.rtsLogHelper.setClosestGeographicMapCellHistory(this, pathsList);
        int closestIndex = -1;
        int shortestDistance = Integer.MAX_VALUE;
        int currentDistance = Integer.MAX_VALUE;
        for (int index = pathsList.size() - 1; index >= 0; index--) {
            BasicArrayList geographicMapCellPositionBasicArrayList = jcast!(BasicArrayList)(pathsList.get(index));
            GeographicMapCellPosition geographicMapCellPosition = jcast!(GeographicMapCellPosition)(geographicMapCellPositionBasicArrayList.get(geographicMapCellPositionBasicArrayList.size() - 1));
            currentDistance = this.layerDistanceUtil.getDistanceAt(this, geographicMapCellPosition.getMidPoint());
            if (currentDistance < shortestDistance) {
                shortestDistance = currentDistance;
                closestIndex = index;
            }
        }
        if (closestIndex >= 0) {
            BasicArrayList geographicMapCellPositionBasicArrayList = jcast!(BasicArrayList)(pathsList.get(closestIndex));
            GeographicMapCellPosition geographicMapCellPosition = jcast!(GeographicMapCellPosition)(geographicMapCellPositionBasicArrayList.get(0));
            this.teleportTo(geographicMapCellPosition);
        }
    }
    

    override void init_(GeographicMapCellHistory geographicMapCellHistory, BasicArrayList geographicMapCellPositionBasicArrayList)
    {
        geographicMapCellHistory.trackAll(geographicMapCellPositionBasicArrayList);
    }
    

    override void onMovement(TrackingEvent trackingEvent)
    {
        try {
            AdvancedRTSGameLayer layerInterface = jcast!(AdvancedRTSGameLayer)(trackingEvent.getLayerInterface());
            if (layerInterface.getGroupInterface()[0] != this.getGroupInterface()[0]) {
                this.getUnitWaypointBehavior().getPossibleTargetList().add(layerInterface);
                layerInterface.onMovementFound(this.getTrackingEvent());
            }
        } catch (JException e) {
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "onMovement", e);
        }
    }
    

    override void onMovementFound(TrackingEvent trackingEvent)
    {
        AdvancedRTSGameLayer layerInterface = jcast!(AdvancedRTSGameLayer)(trackingEvent.getLayerInterface());
        if (layerInterface.getGroupInterface()[0] != this.getGroupInterface()[0]) {
            this.getUnitWaypointBehavior().getPossibleTargetList().add(layerInterface);
        }
    }
    

    void initRangeHack()
    {
        BasicWeaponPart basicWeaponPart = jcast!(BasicWeaponPart)(this.getPartInterfaceArray()[0]);
        WeaponProperties weaponProperties = basicWeaponPart.getWeaponProperties();
        this.weaponRange = weaponProperties.getRange();
        this.initRangeAnimation = AdjustedCircleAnimation.createW(this.weaponRange, this.weaponRange, this.getWidth(), this.basicColorFactory.GREEN);
        int sensorRange = this.weaponRange * UnitLayer.SENSOR_RANGE_MULTIPLIER;
        this.initSensorRangeAnimation = AdjustedCircleAnimation.createW(sensorRange, sensorRange, this.getWidth(), this.basicColorFactory.RED);
        this.getUnitWaypointBehavior().initRange(this.weaponRange);
        this.fireTimeHelper.delay = (cast(int) (weaponProperties.getReloadTime()));
    }
    

    override void processBuiltTick(AllBinaryLayerManager allBinaryLayerManager)
    {
        if (!this.getHealthInterface().isAlive()) {
            if (this.isReadyForExplosion()) {
                int currentFrame = this.destroyAnimationInterface.getFrame();
                int size = this.destroyAnimationInterface.getSize() - 1;
                if (currentFrame == size) {
                    if (!this.getHealthInterface().isAlive()) {
                        this.setDestroyed(true);
                    }
                } else {
                    this.destroyAnimationInterface.nextFrame();
                }
            } else {
                this.setAnimationInterface(this.destroyAnimationInterface);
                SecondaryPlayerQueueFactory.getInstance().add(ExplosionBasicSound.getInstance());
                this.shakeListener.onSmallShakeEvent();
                this.vibration.vibrate(this.duration, 0, 0);
                this.setReadyForExplosion(true);
            }
        } else {
            super.processBuiltTick(allBinaryLayerManager);
        }
        this.captionAnimationHelper.tick();
        this.getUnitWaypointBehavior().processTick(allBinaryLayerManager);
    }
    

    override void teleportTo(GeographicMapCellPosition geographicMapCellPosition)
    {
        GPoint point = geographicMapCellPosition.getMidPoint();
        this.setPosition(point.getX() - this.getHalfWidth(), point.getY() - this.getHalfHeight(), this.z);
    }
    

    override GeographicMapCellPosition getCurrentGeographicMapCellPosition()
    {
        GeographicMapCompositeInterface geographicMapCompositeInterface = jcast!(GeographicMapCompositeInterface)(this.allBinaryGameLayerManagerP);
        BasicGeographicMap geographicMapInterface = geographicMapCompositeInterface.getGeographicMapInterface()[0];
        GeographicMapCellPosition geographicMapCellPosition = geographicMapInterface.getCellPositionAtXY(this.x + this.getHalfWidth(), this.y + this.getHalfHeight());
        RaceTrackGeographicMap raceTrackGeographicMap = jcast!(RaceTrackGeographicMap)(geographicMapInterface);
        if (!raceTrackGeographicMap.isValid(geographicMapCellPosition)) {
            throw jthrowable(new JException("Position is not really on the map: " ~ jstr(geographicMapCellPosition)));
        }
        return geographicMapCellPosition;
    }
    

    override void fire(AllBinaryLayerManager layerManager, GameKeyEvent gameKeyEvent)
    {
        if (this.fireTimeHelper.isTimeTNT()) {
            this.fireAll(layerManager);
        } else {
            this.reload();
        }
    }
    

    override void left()
    {
        this.initResourceAnimation.previousRotation();
        this.decalAnimation.previousRotation();
        this.rotationAnimationInterfaceP.previousRotation();
    }
    

    override void right()
    {
        this.initResourceAnimation.nextRotation();
        this.decalAnimation.nextRotation();
        this.rotationAnimationInterfaceP.nextRotation();
    }
    

    override void down()
    {
        VelocityProperties velocityProperties = this.getVehicleProperties().getVelocityProperties();
        if (!velocityProperties.isOverXYMaxForwardVelocity()) {
            this.accelerate(this.decelerationBasicDecimal);
        }
    }
    

    override void up()
    {
        VelocityProperties velocityProperties = this.getVehicleProperties().getVelocityProperties();
        if (!velocityProperties.isOverXYMaxForwardVelocity()) {
            this.accelerate(this.accelerationBasicDecimal);
        }
    }
    

    override void initInputProcessors()
    {
        this.inputProcessorArray[Canvas.RIGHT] = new SpecialRightGameInputProcessor(this);
        this.inputProcessorArray[Canvas.LEFT] = new SpecialLeftGameInputProcessor(this);
        this.inputProcessorArray[Canvas.KEY_NUM0] = new SpecialFireGameInputProcessor(this);
        this.inputProcessorArray[Canvas.KEY_POUND] = this.inputProcessorArray[Canvas.KEY_NUM0];
        this.inputProcessorArray[Canvas.DOWN] = new SpecialDownGameInputProcessor(this);
        this.inputProcessorArray[Canvas.UP] = new SpecialUpGameInputProcessor(this);
        super.initInputProcessors();
    }
    

    override void processInput(AllBinaryLayerManager layerManager)
    {
        BasicArrayList list = this.getGameKeyEventList();
        int size = list.size();
        for (int index = 0; index < size; index++) {
            JObject anyType = list.get(index);
            int key = GameKeyEventUtil.getKey(anyType);
            this.inputProcessorArray[key].processEvent(layerManager, GameKeyEvent.NONE);
        }
        list.clear();
        this.groundFriction();
        this.move();
    }
    

    void accelerate(BasicDecimal accelerate)
    {
        this.getVehicleProperties().getVelocityProperties().addVelocityi(accelerate.getUnscaled(), cast(int) (this.rotationAnimationInterfaceP.getAngleInfoP().getAngle()), 90);
    }
    

    void fireAll(AllBinaryLayerManager layerManager)
    {
        AngleInfo angleInfo = this.rotationAnimationInterfaceP.getAngleInfoP();
        int angle = cast(int) ((angleInfo.getAngle() + this.slightAngle));
        this.hashtable.put(SmallIntegerSingletonFactory.getInstance().getAt(1), SmallIntegerSingletonFactory.getInstance().getAt(cast(int) (AngleFactory.getInstance().getAt(angle).getValue())));
        SalvoInterface salvoInterface = jcast!(SalvoInterface)(this.getPartInterfaceArray()[0]);
        salvoInterface.process(layerManager, cast(short) (angle), cast(short) (90));
    }
    

    override void downgrade()
    {
        if (this.getLevel() > 1) {
            super.downgrade();
        }
    }
    

    override void upgrade()
    {
        super.upgrade();
        this.initRangeHack();
    }
    

    void groundFriction()
    {
        VehicleFrictionProperties vehicleFrictionProperties = this.getVehicleProperties().getVehicleFrictionProperties();
        this.getVehicleProperties().getVehicleFrictionProperties().friction(this.getVehicleProperties().getVelocityProperties(), vehicleFrictionProperties.getTireFrictionNominator());
    }
    

    override void trackTo(string reason)
    {
        WaypointBehaviorBase waypointBehaviorBase = jcast!(WaypointBehaviorBase)(this.waypointBehaviorBase);
        GeographicMapCellPosition nextUnvisitedPathGeographicMapCellPosition = waypointBehaviorBase.getNextUnvisitedPathGeographicMapCellPosition();
        GPoint point = nextUnvisitedPathGeographicMapCellPosition.getMidPoint();
        int dx = (this.getXP() + this.getHalfWidth()) - point.getX();
        int dy = (this.getYP() + this.getHalfHeight()) - point.getY();
        this.rtsLogHelper.trackTo(this, nextUnvisitedPathGeographicMapCellPosition, dx, dy, reason);
        this.trackToDXY(dx, dy);
    }
    

    override void trackToDXY(int dx, int dy)
    {
        int angleOfTarget = 0;
        this.trackToDXYTargetAngle(dx, dy, angleOfTarget);
    }
    

    private bool turnTo(int dx, int dy, int targetAngle)
    {
        WaypointBehaviorBase waypointBehaviorBase = jcast!(WaypointBehaviorBase)(this.waypointBehaviorBase);
        GeographicMapCellPosition nextUnvisitedPathGeographicMapCellPosition = waypointBehaviorBase.getNextUnvisitedPathGeographicMapCellPosition();
        bool evading = false;
        if (this.getUnitWaypointBehavior().getSensorAction() is SensorActionFactory.getInstance().EVADE) {
            this.rtsLogHelper.evade(this);
            evading = true;
            targetAngle += 180;
        }
        AngleInfo angleInfo = this.rotationAnimationInterfaceP.getAngleInfoP();
        int angle = FrameUtil.getInstance().adjustAngleToFrameAngle(cast(int) (angleInfo.getAngle()) - 270);
        this.rtsLogHelper.turnTo(this, dx, dy, angleInfo, angle, this.movementAngle, evading, targetAngle);
        GameKeyEventFactory gameKeyEventFactory = GameKeyEventFactory.getInstance();
        if (dx == 0 && dy == 0) {
            this.rtsLogHelper.doneMoving(this);
            return true;
        } else if ((cast(int) (this.movementAngle.getValue())) == angle) {
            if (dx > 0 && this.movementAngle is this.angleFactory.LEFT) {
                this.rtsLogHelper.movingLeft(this);
                return false;
            }
            if (dx < 0 && this.movementAngle is this.angleFactory.RIGHT) {
                this.rtsLogHelper.movingRight(this);
                return false;
            }
            if (dy > 0 && this.movementAngle is this.angleFactory.UP) {
                this.rtsLogHelper.movingUp(this);
                return false;
            }
            if (dy < 0 && this.movementAngle is this.angleFactory.DOWN) {
                this.rtsLogHelper.movingDown(this);
                return false;
            }
            this.rtsLogHelper.currentMoveEnded(this);
            if (this.movementAngle is this.angleFactory.LEFT || this.movementAngle is this.angleFactory.RIGHT) {
                this.handleDeltalY(dx, dy);
            } else if (this.movementAngle is this.angleFactory.UP || this.movementAngle is this.angleFactory.DOWN) {
                this.handleDeltalX(dx, dy);
            }
            return true;
        } else {
            if (nextUnvisitedPathGeographicMapCellPosition !is SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION) {
                if (this.steeringInsideGeographicMapCellPosition !is nextUnvisitedPathGeographicMapCellPosition) {
                    if (Math.abs(dx) > Math.abs(dy) && dy != 0) {
                        this.handleDeltalY(dx, dy);
                    } else if (dx != 0) {
                        this.handleDeltalX(dx, dy);
                    } else {
                        this.handleDeltalY(dx, dy);
                    }
                }
                int deltaAngle2 = this.movementAngle.getValue() - angle;
                if (deltaAngle2 > 0) {
                    this.rtsLogHelper.rotateRight(this);
                    this.getGameKeyEventList().add(gameKeyEventFactory.getInstanceForKey(this, Canvas.RIGHT));
                } else {
                    this.rtsLogHelper.rotateLeft(this);
                    this.getGameKeyEventList().add(gameKeyEventFactory.getInstanceForKey(this, Canvas.LEFT));
                }
                return true;
            } else {
                this.rtsLogHelper.noRotation(this);
            }
            return false;
        }
        return false;
    }
    

    private void handleDeltalX(int dx, int dy)
    {
        WaypointBehaviorBase waypointBehaviorBase = jcast!(WaypointBehaviorBase)(this.waypointBehaviorBase);
        GeographicMapCellPosition nextUnvisitedPathGeographicMapCellPosition = waypointBehaviorBase.getNextUnvisitedPathGeographicMapCellPosition();
        if (dx > 0) {
            this.movementAngle = this.angleFactory.LEFT;
            this.steeringInsideGeographicMapCellPosition = nextUnvisitedPathGeographicMapCellPosition;
        } else {
            this.movementAngle = this.angleFactory.RIGHT;
            this.steeringInsideGeographicMapCellPosition = nextUnvisitedPathGeographicMapCellPosition;
        }
        this.rtsLogHelper.handle(this, this.movementAngle);
    }
    

    private void handleDeltalY(int dx, int dy)
    {
        WaypointBehaviorBase waypointBehaviorBase = jcast!(WaypointBehaviorBase)(this.waypointBehaviorBase);
        GeographicMapCellPosition nextUnvisitedPathGeographicMapCellPosition = waypointBehaviorBase.getNextUnvisitedPathGeographicMapCellPosition();
        if (dy > 0) {
            this.movementAngle = this.angleFactory.UP;
            this.steeringInsideGeographicMapCellPosition = nextUnvisitedPathGeographicMapCellPosition;
        } else {
            this.movementAngle = this.angleFactory.DOWN;
            this.steeringInsideGeographicMapCellPosition = nextUnvisitedPathGeographicMapCellPosition;
        }
        this.rtsLogHelper.handle(this, this.movementAngle);
    }
    

    private void trackToDXYTargetAngle(int dx, int dy, int targetAngle)
    {
        BasicArrayList list = this.getUnitWaypointBehavior().getSteeringVisitorList();
        if (list.size() > 0) {
            for (int index = list.size() - 1; index >= 0; index--) {
                SteeringVisitor steeringVisitor = jcast!(SteeringVisitor)(list.get(index));
                JObject anyType = steeringVisitor.visit(this);
                if (anyType is null) {
                    list.removeAt(index);
                }
            }
            this.fireOrMove();
        } else if (!this.turnTo(dx, dy, targetAngle)) {
            this.fireOrMove();
        }
    }
    

    void fireOrMove()
    {
        GameKeyEventFactory gameKeyEventFactory = GameKeyEventFactory.getInstance();
        if (this.getUnitWaypointBehavior().needToMove()) {
            this.rtsLayer2LogHelper.steeringUp(this);
            if (this.showMoreCaptionStates && !this.captionAnimationHelper.isShowing()) {
                this.captionAnimationHelper.update(UnitLayer.MOVE, this.basicColorFactory.GREEN);
            }
            this.getGameKeyEventList().add(gameKeyEventFactory.getInstanceForKey(this, Canvas.UP));
        } else {
            this.captionAnimationHelper.update(CommonPhoneStrings.getInstance().FIRE, this.basicColorFactory.RED);
            this.rtsLayer2LogHelper.steeringFireOrStop(this);
            this.allStop();
            this.getGameKeyEventList().add(gameKeyEventFactory.getInstanceForKey(this, Canvas.KEY_NUM0));
            TrackingEventHandler.getInstance().fireEvent(this.getTrackingEvent());
        }
    }
    

    override void move()
    {
        try {
            VelocityProperties velocityProperties = this.getVehicleProperties().getVelocityProperties();
            long velocityXScaled = cast(long) (velocityProperties.getVelocityXBasicDecimalP().getScaled());
            long velocityYScaled = cast(long) (velocityProperties.getVelocityYBasicDecimalP().getScaled());
            this.getUnitWaypointBehavior().move();
            if (velocityXScaled != 0L || velocityYScaled != 0L) {
                this.getUnitWaypointBehavior().setMoving(true);
                GeographicMapCompositeInterface geographicMapCompositeInterface = jcast!(GeographicMapCompositeInterface)(this.allBinaryGameLayerManagerP);
                BasicGeographicMap geographicMapInterface = geographicMapCompositeInterface.getGeographicMapInterface()[0];
                this.layerPartialCellPositionsUtil.getAllDXY(geographicMapInterface, this, cast(int) (velocityXScaled), cast(int) (velocityYScaled), UnitLayer.getPartialpositionlist());
                GeographicMapCellPosition cellPosition = jcast!(GeographicMapCellPosition)(DropCellPositionHistory.getInstance().getCellPositionWithDrop(UnitLayer.getPartialpositionlist()));
                if (cellPosition is this.cellPositionFactory.NONE) {
                    AllBinaryTiledLayer tiledLayer = geographicMapInterface.getAllBinaryTiledLayer();
                    TiledLayerUtil tiledLayerUtil = TiledLayerUtil.getInstance();
                    int x = this.x + cast(int) (velocityXScaled);
                    int y = this.y + cast(int) (velocityYScaled);
                    x = tiledLayerUtil.keepOnMapX(tiledLayer, x, this.getWidth());
                    y = tiledLayerUtil.keepOnMapY(tiledLayer, y, this.getHeight());
                    this.setPosition(x, y, this.z);
                } else {
                    AllBinaryLayer allbinaryLayer = DropCellPositionHistory.getInstance().getLayerInterface(cellPosition);
                    this.getUnitWaypointBehavior().setMovingFromStopped(false);
                    this.getUnitWaypointBehavior().addBuildingChase(allbinaryLayer, cellPosition);
                }
            }
            if (this.getUnitWaypointBehavior().isMoving()) {
                TrackingEventHandler.getInstance().fireEvent(this.getTrackingEvent());
            } else {
                this.getUnitWaypointBehavior().setMovingFromStopped(false);
            }
            if (this.getUnitWaypointBehavior().isMovingFromStopped() && this.isVisible()) {
                SecondaryPlayerQueueFactory.getInstance().add(this.moveSoundInterface);
            }
        } catch (JException e) {
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "move", e);
        }
    }
    

    override void allStop()
    {
        VelocityProperties velocityProperties = this.getVehicleProperties().getVelocityProperties();
        velocityProperties.getVelocityXBasicDecimalP().setint(0);
        velocityProperties.getVelocityYBasicDecimalP().setint(0);
    }
    

    override void paint(Graphics graphics)
    {
        if (this.isVisible()) {
            super.paint(graphics);
            ViewPositionBase viewPosition = this.getViewPosition();
            int viewX = viewPosition.getX();
            int viewY = viewPosition.getY();
            this.decalAnimation.paintXY(graphics, viewX, viewY);
            this.rangeAnimation.paintXY(graphics, viewX, viewY);
            this.sensorRangeAnimation.paintXY(graphics, viewX, viewY);
            this.damageFloatersPaintableInterface.paint(graphics);
            this.healthBar.paint(graphics);
            this.captionAnimationHelper.paintXY(graphics, viewX, viewY);
            this.pathAnimation.paintXY(graphics, viewX, viewY);
            this.resourceAnimation.paintXY(graphics, viewX, viewY);
        }
    }
    

    void onBuildingEvent(RTSLayerEvent event)
    {
        BuildingLayer buildingLayer = jcast!(BuildingLayer)(event.getRtsLayer());
        this.getUnitWaypointBehavior().moveAwayFromBuilding(buildingLayer);
    }
    

    VehicleProperties getVehicleProperties()
    {
        return this.vehicleProperties;
    }
    

    override void damage(int damage, int damageType)
    {
        super.damage(damage, damageType);
        this.damageFloaters.add(damage);
        if (damage > 0) {
            this.getHealthInterface().damage(damage);
        }
    }
    

    override int getDamage(int damageType)
    {
        return 0;
    }
    

    override void setDestroyed(bool destroyed)
    {
        this.logUtil.putF(this.commonStrings.START, this, "setDestroyed");
        super.setDestroyed(destroyed);
        if (this.isDestroyed()) {
            WaypointEventHandlerFactory.getInstance(this.getGroupInterface()[0]).removeListener(this.getUnitWaypointBehavior());
            TrackingEventHandler.getInstance().removeListener(this);
            BuildingEventHandler.getInstance().removeListener(this);
            if (!this.getHealthInterface().isAlive()) {
                int damage = this.getHealthInterface().getMaxHealth();
                if (damage > 10) {
                    SecondaryPlayerQueueFactory.getInstance().add(ExplosionBasicSound.getInstance());
                    if (damage < 100) {
                        this.shakeListener.onSmallShakeEvent();
                        this.vibration.vibrate(this.duration, 0, 0);
                    } else if (damage < 1000) {
                        this.shakeListener.onMediumShakeEvent();
                        this.vibration.vibrate(this.duration * 2, 0, 0);
                    } else if (damage < 3000) {
                        this.shakeListener.onLargeShakeEvent();
                        this.vibration.vibrate(this.duration * 4, 0, 0);
                    }
                }
            }
        }
    }
    

    int getLoad()
    {
        return this.resourceLoad;
    }
    

    void clearResourceAnimation()
    {
        this.resourceAnimation = jcast!(IndexedAnimation)(NullIndexedAnimationFactory.getFactoryInstance().getInstance(0));
    }
    

    override void setLoad(int resource)
    {
        if (resource > 0) {
            this.resourceAnimation = this.initResourceAnimation;
        } else {
            this.clearResourceAnimation();
        }
        this.resourceLoad = resource;
    }
    

    void addLoad(int resource)
    {
        this.resourceLoad += resource;
    }
    

    override void handleCost(PathFindingLayerInterface ownerLayer)
    {
        if (this.getLoad() > 0) {
            this.CAPITAL_EVENT.setValue(this.getLoad());
            CapitalEventHandlerFactory.getInstance(ownerLayer.getGroupInterface()[0]).fireEvent(this.CAPITAL_EVENT);
            this.setLoad(0);
        }
    }
    

    override SelectionHudPaintable createHudPaintable()
    {
        RTSLayerHudPaintable rtsLayerHudPaintable = RTSLayerHudPaintable.getInstance();
        rtsLayerHudPaintable.setBasicColorP(this.allBinaryGameLayerManagerP.getForegroundBasicColor());
        rtsLayerHudPaintable.setRtsLayer(this);
        return rtsLayerHudPaintable;
    }
    

    override SelectionHudPaintable getHudPaintable()
    {
        RTSLayerHudPaintable rtsLayerHudPaintable = RTSLayerHudPaintable.getInstance();
        return rtsLayerHudPaintable;
    }
    

    override int getType()
    {
        return 1;
    }
    

    static int getStaticType()
    {
        return 1;
    }
    

    UnitWaypointBehavior getUnitWaypointBehavior()
    {
        return jcast!(UnitWaypointBehavior)(this.getWaypointBehavior());
    }
    

    override TrackingEvent getTrackingEvent()
    {
        return this.trackingEvent;
    }
    

    override CaptionAnimationHelperBase getCaptionAnimationHelper()
    {
        return this.captionAnimationHelper;
    }
    

    override bool isSelfUpgradeable()
    {
        return false;
    }
    

    short getMaxResourceLoad()
    {
        return this.maxResourceLoad;
    }
    

    static BasicArrayList getPartialpositionlist()
    {
        return UnitLayer.partialPositionList;
    }
}

