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
module org_allbinary_game_layer_AdvancedRTSGameLayer;

import jall;
static import javax_microedition_lcdui_Canvas;
static import org_allbinary_animation_AnimationInterfaceFactoryInterface;
static import org_allbinary_animation_NullAnimationFactory;
static import org_allbinary_animation_NullIndexedAnimationFactory;
static import org_allbinary_animation_ProceduralAnimationInterfaceFactoryInterface;
static import org_allbinary_animation_transition_shake_ShakeAnimationListener;
static import org_allbinary_direction_Direction;
static import org_allbinary_direction_DirectionFactory;
static import org_allbinary_game_GameTypeFactory;
static import org_allbinary_game_combat_destroy_event_DestroyedEvent;
static import org_allbinary_game_combat_destroy_event_DestroyedEventHandler;
static import org_allbinary_game_combat_destroy_event_DestroyedEventListenerInterface;
static import org_allbinary_game_health_Health;
static import org_allbinary_game_identification_Group;
static import org_allbinary_game_identification_GroupFactory;
static import org_allbinary_game_input_event_GameKeyEventFactory;
static import org_allbinary_game_input_form_NullRTSFormInputFactory;
static import org_allbinary_game_input_form_RTSFormInput;
static import org_allbinary_game_layer_building_event_BuildingEventHandler;
static import org_allbinary_game_layer_waypoint_Waypoint2LogHelper;
static import org_allbinary_game_layer_waypoint_Waypoint2SelectedLogHelper;
static import org_allbinary_game_layer_waypoint_WaypointBase;
static import org_allbinary_game_layer_waypoint_WaypointLogHelper;
static import org_allbinary_game_layer_waypoint_WaypointRunnableLogHelper;
static import org_allbinary_game_layer_waypoint_WaypointRunnableSelectedLogHelper;
static import org_allbinary_game_layer_waypoint_WaypointSelectedLogHelper;
static import org_allbinary_game_multiplayer_layer_RemoteInfo;
static import org_allbinary_game_tick_NullTickable;
static import org_allbinary_game_tick_TickableInterface;
static import org_allbinary_game_view_TileLayerPositionIntoViewPosition;
static import org_allbinary_graphics_Rectangle;
static import org_allbinary_graphics_RectangleFactory;
static import org_allbinary_layer_AllBinaryLayer;
static import org_allbinary_logic_string_StringUtil;
static import org_allbinary_math_AngleInfo;
static import org_allbinary_math_FrameUtil;
static import org_allbinary_media_AllBinaryVibrationME;
static import org_allbinary_media_graphics_geography_map_BasicGeographicMap;
static import org_allbinary_media_graphics_geography_map_GeographicMapCellPosition;
static import org_allbinary_media_graphics_geography_map_GeographicMapCompositeInterface;
static import org_allbinary_media_graphics_geography_map_GeographicMapDirectionUtil;
static import org_allbinary_util_BasicArrayList;
static import org_allbinary_view_ViewPositionBase;
static import org_allbinary_game_layer_RTSLayer;
static import org_allbinary_game_layer_NullPathFindingLayer;
static import org_allbinary_game_layer_AdvancedRTSProperties;
static import org_allbinary_game_layer_PathFindingLayerInterface;
static import org_allbinary_game_layer_WaypointBehaviorBase;
static import org_allbinary_game_layer_AdvancedRTSPlayerLayerInterface;
static import org_allbinary_game_layer_RTSPlayerLayerInterface;
static import org_allbinary_game_layer_RTSLayerUtil;

class AdvancedRTSGameLayer : org_allbinary_game_layer_RTSLayer.RTSLayer, org_allbinary_game_combat_destroy_event_DestroyedEventListenerInterface.DestroyedEventListenerInterface
{
    alias Canvas = javax_microedition_lcdui_Canvas.Canvas;
    alias AnimationInterfaceFactoryInterface = org_allbinary_animation_AnimationInterfaceFactoryInterface.AnimationInterfaceFactoryInterface;
    alias NullAnimationFactory = org_allbinary_animation_NullAnimationFactory.NullAnimationFactory;
    alias NullIndexedAnimationFactory = org_allbinary_animation_NullIndexedAnimationFactory.NullIndexedAnimationFactory;
    alias ProceduralAnimationInterfaceFactoryInterface = org_allbinary_animation_ProceduralAnimationInterfaceFactoryInterface.ProceduralAnimationInterfaceFactoryInterface;
    alias ShakeAnimationListener = org_allbinary_animation_transition_shake_ShakeAnimationListener.ShakeAnimationListener;
    alias Direction = org_allbinary_direction_Direction.Direction;
    alias DirectionFactory = org_allbinary_direction_DirectionFactory.DirectionFactory;
    alias GameTypeFactory = org_allbinary_game_GameTypeFactory.GameTypeFactory;
    alias DestroyedEvent = org_allbinary_game_combat_destroy_event_DestroyedEvent.DestroyedEvent;
    alias DestroyedEventHandler = org_allbinary_game_combat_destroy_event_DestroyedEventHandler.DestroyedEventHandler;
    alias DestroyedEventListenerInterface = org_allbinary_game_combat_destroy_event_DestroyedEventListenerInterface.DestroyedEventListenerInterface;
    alias Health = org_allbinary_game_health_Health.Health;
    alias Group = org_allbinary_game_identification_Group.Group;
    alias GroupFactory = org_allbinary_game_identification_GroupFactory.GroupFactory;
    alias GameKeyEventFactory = org_allbinary_game_input_event_GameKeyEventFactory.GameKeyEventFactory;
    alias NullRTSFormInputFactory = org_allbinary_game_input_form_NullRTSFormInputFactory.NullRTSFormInputFactory;
    alias RTSFormInput = org_allbinary_game_input_form_RTSFormInput.RTSFormInput;
    alias BuildingEventHandler = org_allbinary_game_layer_building_event_BuildingEventHandler.BuildingEventHandler;
    alias Waypoint2LogHelper = org_allbinary_game_layer_waypoint_Waypoint2LogHelper.Waypoint2LogHelper;
    alias Waypoint2SelectedLogHelper = org_allbinary_game_layer_waypoint_Waypoint2SelectedLogHelper.Waypoint2SelectedLogHelper;
    alias WaypointBase = org_allbinary_game_layer_waypoint_WaypointBase.WaypointBase;
    alias WaypointLogHelper = org_allbinary_game_layer_waypoint_WaypointLogHelper.WaypointLogHelper;
    alias WaypointRunnableLogHelper = org_allbinary_game_layer_waypoint_WaypointRunnableLogHelper.WaypointRunnableLogHelper;
    alias WaypointRunnableSelectedLogHelper = org_allbinary_game_layer_waypoint_WaypointRunnableSelectedLogHelper.WaypointRunnableSelectedLogHelper;
    alias WaypointSelectedLogHelper = org_allbinary_game_layer_waypoint_WaypointSelectedLogHelper.WaypointSelectedLogHelper;
    alias RemoteInfo = org_allbinary_game_multiplayer_layer_RemoteInfo.RemoteInfo;
    alias NullTickable = org_allbinary_game_tick_NullTickable.NullTickable;
    alias TickableInterface = org_allbinary_game_tick_TickableInterface.TickableInterface;
    alias TileLayerPositionIntoViewPosition = org_allbinary_game_view_TileLayerPositionIntoViewPosition.TileLayerPositionIntoViewPosition;
    alias Rectangle = org_allbinary_graphics_Rectangle.Rectangle;
    alias RectangleFactory = org_allbinary_graphics_RectangleFactory.RectangleFactory;
    alias AllBinaryLayer = org_allbinary_layer_AllBinaryLayer.AllBinaryLayer;
    alias StringUtil = org_allbinary_logic_string_StringUtil.StringUtil;
    alias AngleInfo = org_allbinary_math_AngleInfo.AngleInfo;
    alias FrameUtil = org_allbinary_math_FrameUtil.FrameUtil;
    alias AllBinaryVibrationME = org_allbinary_media_AllBinaryVibrationME.AllBinaryVibrationME;
    alias BasicGeographicMap = org_allbinary_media_graphics_geography_map_BasicGeographicMap.BasicGeographicMap;
    alias GeographicMapCellPosition = org_allbinary_media_graphics_geography_map_GeographicMapCellPosition.GeographicMapCellPosition;
    alias GeographicMapCompositeInterface = org_allbinary_media_graphics_geography_map_GeographicMapCompositeInterface.GeographicMapCompositeInterface;
    alias GeographicMapDirectionUtil = org_allbinary_media_graphics_geography_map_GeographicMapDirectionUtil.GeographicMapDirectionUtil;
    alias BasicArrayList = org_allbinary_util_BasicArrayList.BasicArrayList;
    alias ViewPositionBase = org_allbinary_view_ViewPositionBase.ViewPositionBase;
    alias RTSLayer = org_allbinary_game_layer_RTSLayer.RTSLayer;
    alias NullPathFindingLayer = org_allbinary_game_layer_NullPathFindingLayer.NullPathFindingLayer;
    alias AdvancedRTSProperties = org_allbinary_game_layer_AdvancedRTSProperties.AdvancedRTSProperties;
    alias PathFindingLayerInterface = org_allbinary_game_layer_PathFindingLayerInterface.PathFindingLayerInterface;
    alias WaypointBehaviorBase = org_allbinary_game_layer_WaypointBehaviorBase.WaypointBehaviorBase;
    alias AdvancedRTSPlayerLayerInterface = org_allbinary_game_layer_AdvancedRTSPlayerLayerInterface.AdvancedRTSPlayerLayerInterface;
    alias RTSPlayerLayerInterface = org_allbinary_game_layer_RTSPlayerLayerInterface.RTSPlayerLayerInterface;
    alias RTSLayerUtil = org_allbinary_game_layer_RTSLayerUtil.RTSLayerUtil;
    ShakeAnimationListener shakeListener;
    AllBinaryVibrationME vibration;
    int duration;
    private PathFindingLayerInterface parentLayer;
    TickableInterface waypointBehaviorBase;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_AdvancedRTSGameLayer()
{
    this.parentLayer = NullPathFindingLayer.NULL_PATH_FINDING_LAYER;
    this.waypointBehaviorBase = NullTickable.getInstance();
}
    static if (__traits(hasMember, org_allbinary_game_layer_RTSLayer.RTSLayer, "updateWaypointBehavior") && __traits(getOverloads, org_allbinary_game_layer_RTSLayer.RTSLayer, "updateWaypointBehavior").length > 0) alias updateWaypointBehavior = org_allbinary_game_layer_RTSLayer.RTSLayer.updateWaypointBehavior;
    static if (__traits(hasMember, org_allbinary_game_layer_RTSLayer.RTSLayer, "construct") && __traits(getOverloads, org_allbinary_game_layer_RTSLayer.RTSLayer, "construct").length > 0) alias construct = org_allbinary_game_layer_RTSLayer.RTSLayer.construct;
    static if (__traits(hasMember, org_allbinary_game_layer_RTSLayer.RTSLayer, "setDestroyed") && __traits(getOverloads, org_allbinary_game_layer_RTSLayer.RTSLayer, "setDestroyed").length > 0) alias setDestroyed = org_allbinary_game_layer_RTSLayer.RTSLayer.setDestroyed;
    static if (__traits(hasMember, org_allbinary_game_layer_RTSLayer.RTSLayer, "getParentLayer") && __traits(getOverloads, org_allbinary_game_layer_RTSLayer.RTSLayer, "getParentLayer").length > 0) alias getParentLayer = org_allbinary_game_layer_RTSLayer.RTSLayer.getParentLayer;
    static if (__traits(hasMember, org_allbinary_game_layer_RTSLayer.RTSLayer, "getWaypointBehavior") && __traits(getOverloads, org_allbinary_game_layer_RTSLayer.RTSLayer, "getWaypointBehavior").length > 0) alias getWaypointBehavior = org_allbinary_game_layer_RTSLayer.RTSLayer.getWaypointBehavior;
    static if (__traits(hasMember, org_allbinary_game_layer_RTSLayer.RTSLayer, "getWaypointLogHelper") && __traits(getOverloads, org_allbinary_game_layer_RTSLayer.RTSLayer, "getWaypointLogHelper").length > 0) alias getWaypointLogHelper = org_allbinary_game_layer_RTSLayer.RTSLayer.getWaypointLogHelper;
    static if (__traits(hasMember, org_allbinary_game_layer_RTSLayer.RTSLayer, "getWaypoint2LogHelper") && __traits(getOverloads, org_allbinary_game_layer_RTSLayer.RTSLayer, "getWaypoint2LogHelper").length > 0) alias getWaypoint2LogHelper = org_allbinary_game_layer_RTSLayer.RTSLayer.getWaypoint2LogHelper;
    static if (__traits(hasMember, org_allbinary_game_layer_RTSLayer.RTSLayer, "getWaypointRunnableLogHelper") && __traits(getOverloads, org_allbinary_game_layer_RTSLayer.RTSLayer, "getWaypointRunnableLogHelper").length > 0) alias getWaypointRunnableLogHelper = org_allbinary_game_layer_RTSLayer.RTSLayer.getWaypointRunnableLogHelper;
    static if (__traits(hasMember, org_allbinary_game_layer_RTSLayer.RTSLayer, "shouldAddWaypointFromBuilding") && __traits(getOverloads, org_allbinary_game_layer_RTSLayer.RTSLayer, "shouldAddWaypointFromBuilding").length > 0) alias shouldAddWaypointFromBuilding = org_allbinary_game_layer_RTSLayer.RTSLayer.shouldAddWaypointFromBuilding;
    static if (__traits(hasMember, org_allbinary_game_layer_RTSLayer.RTSLayer, "isWaypointListEmptyOrOnlyTargets") && __traits(getOverloads, org_allbinary_game_layer_RTSLayer.RTSLayer, "isWaypointListEmptyOrOnlyTargets").length > 0) alias isWaypointListEmptyOrOnlyTargets = org_allbinary_game_layer_RTSLayer.RTSLayer.isWaypointListEmptyOrOnlyTargets;
    static if (__traits(hasMember, org_allbinary_game_layer_RTSLayer.RTSLayer, "buildingChase") && __traits(getOverloads, org_allbinary_game_layer_RTSLayer.RTSLayer, "buildingChase").length > 0) alias buildingChase = org_allbinary_game_layer_RTSLayer.RTSLayer.buildingChase;
    static if (__traits(hasMember, org_allbinary_game_layer_RTSLayer.RTSLayer, "getSurroundingGeographicMapCellPositionList") && __traits(getOverloads, org_allbinary_game_layer_RTSLayer.RTSLayer, "getSurroundingGeographicMapCellPositionList").length > 0) alias getSurroundingGeographicMapCellPositionList = org_allbinary_game_layer_RTSLayer.RTSLayer.getSurroundingGeographicMapCellPositionList;
    static if (__traits(hasMember, org_allbinary_game_layer_RTSLayer.RTSLayer, "setSelected") && __traits(getOverloads, org_allbinary_game_layer_RTSLayer.RTSLayer, "setSelected").length > 0) alias setSelected = org_allbinary_game_layer_RTSLayer.RTSLayer.setSelected;
    static if (__traits(hasMember, org_allbinary_game_layer_RTSLayer.RTSLayer, "onDestroyed") && __traits(getOverloads, org_allbinary_game_layer_RTSLayer.RTSLayer, "onDestroyed").length > 0) alias onDestroyed = org_allbinary_game_layer_RTSLayer.RTSLayer.onDestroyed;
    

    static AdvancedRTSGameLayer createSimulated()
    {
        AnimationInterfaceFactoryInterface nullAnimationInterfaceFactoryInterface = NullAnimationFactory.getFactoryInstance();
        AnimationInterfaceFactoryInterface nullIndexedAnimationInterfaceFactoryInterface = NullIndexedAnimationFactory.getFactoryInstance();
        return new AdvancedRTSGameLayer(RemoteInfo.REMOTE_INFO, NullPathFindingLayer.NULL_PATH_FINDING_LAYER, AdvancedRTSProperties.createPropertiesSimulated(), GroupFactory.getInstance().NULL_GROUP_ARRAY, StringUtil.getInstance().EMPTY_STRING, StringUtil.getInstance().EMPTY_STRING, Health.NULL_HEALTH, NullRTSFormInputFactory.getInstance(), nullAnimationInterfaceFactoryInterface, nullIndexedAnimationInterfaceFactoryInterface, nullAnimationInterfaceFactoryInterface, nullAnimationInterfaceFactoryInterface, nullIndexedAnimationInterfaceFactoryInterface, NullIndexedAnimationFactory.getFactoryInstance(), RectangleFactory.SINGLETON, 0, 0, new TileLayerPositionIntoViewPosition());
    }
    

    this(RemoteInfo remoteInfo, PathFindingLayerInterface parentLayer, AdvancedRTSProperties advancedRTSProperties, Group[] groupInterface, string rootName, string name, Health healthInterface, RTSFormInput rtsFormInput, AnimationInterfaceFactoryInterface animationInterfaceFactoryInterface, AnimationInterfaceFactoryInterface emptyAnimationInterfaceFactoryInterface, AnimationInterfaceFactoryInterface baseAnimationInterfaceFactoryInterface, AnimationInterfaceFactoryInterface buildAnimationInterfaceFactoryInterface, AnimationInterfaceFactoryInterface verticleBuildAnimationInterfaceFactoryInterface, ProceduralAnimationInterfaceFactoryInterface proceduralAnimationInterfaceFactoryInterface, Rectangle rectangle, int x, int y, ViewPositionBase viewPosition)
    {
        super(remoteInfo, groupInterface, rootName, name, healthInterface, rtsFormInput, animationInterfaceFactoryInterface, emptyAnimationInterfaceFactoryInterface, baseAnimationInterfaceFactoryInterface, buildAnimationInterfaceFactoryInterface, verticleBuildAnimationInterfaceFactoryInterface, proceduralAnimationInterfaceFactoryInterface, rectangle, x, y, viewPosition);
        this.jfields_AdvancedRTSGameLayer();
        this.setVisible(false);
        this.setWaypointBehavior(new WaypointBehaviorBase());
        this.shakeListener = advancedRTSProperties.shakeListener;
        this.vibration = advancedRTSProperties.vibration;
        this.duration = advancedRTSProperties.duration;
        this.setParentLayer(parentLayer);
    }
    

    override void updateWaypointBehavior(BasicGeographicMap geographicMapInterface)
    {
        super.updateWaypointBehavior(geographicMapInterface);
        this.getWaypointBehavior().getWaypoint().setAllBinaryGameLayerManager(this.allBinaryGameLayerManagerP);
    }
    

    void initVisibility(RTSPlayerLayerInterface rtsPlayerLayerInterface)
    {
        AdvancedRTSPlayerLayerInterface advancedRTSPlayerLayerInterface = jcast!(AdvancedRTSPlayerLayerInterface)(rtsPlayerLayerInterface);
        if (advancedRTSPlayerLayerInterface.isLocalPlayer() || advancedRTSPlayerLayerInterface.getGameType() is GameTypeFactory.getInstance().BOT) {
            this.setVisible(true);
        } else {
            this.setVisible(false);
        }
    }
    

    override void construct(RTSPlayerLayerInterface rtsPlayerLayerInterface)
    {
        super.construct(rtsPlayerLayerInterface);
        this.initVisibility(rtsPlayerLayerInterface);
        BuildingEventHandler.getInstance().addListenerInterface(this.getWaypointBehavior().getWaypoint());
    }
    

    override void setDestroyed(bool destroyed)
    {
        super.setDestroyed(destroyed);
        if (this.isDestroyed()) {
            BuildingEventHandler.getInstance().removeListener(this.getWaypointBehavior().getWaypoint());
            BuildingEventHandler.getInstance().removeListener(this);
            DestroyedEventHandler.getInstance().addListener(this);
            RTSLayerUtil.getInstance().destroyAndClear(this.getWaypointBehavior().getOwnedWaypointList());
        }
    }
    

    override PathFindingLayerInterface getParentLayer()
    {
        return this.parentLayer;
    }
    

    void setParentLayer(PathFindingLayerInterface parentLayer)
    {
        this.parentLayer = parentLayer;
    }
    

    override WaypointBehaviorBase getWaypointBehavior()
    {
        return jcast!(WaypointBehaviorBase)(this.waypointBehaviorBase);
    }
    

    void setWaypointBehavior(WaypointBehaviorBase unitWaypointHelper)
    {
        this.waypointBehaviorBase = unitWaypointHelper;
    }
    

    override WaypointLogHelper getWaypointLogHelper()
    {
        return this.waypointLogHelperP;
    }
    

    override Waypoint2LogHelper getWaypoint2LogHelper()
    {
        return this.waypoint2LogHelperP;
    }
    

    override WaypointRunnableLogHelper getWaypointRunnableLogHelper()
    {
        return this.waypointRunnableLogHelperP;
    }
    

    override bool shouldAddWaypointFromBuilding()
    {
        if (this.parentLayer !is NullPathFindingLayer.NULL_PATH_FINDING_LAYER) {
            AdvancedRTSGameLayer parentAdvancedRTSGameLayer = jcast!(AdvancedRTSGameLayer)(this.parentLayer);
            if (parentAdvancedRTSGameLayer.getType() != 1) {
                return true;
            }
        }
        return false;
    }
    

    override bool isWaypointListEmptyOrOnlyTargets()
    {
        if (this.getType() != 1) {
            return true;
        }
        return false;
    }
    

    override bool buildingChase(AllBinaryLayer allbinaryLayer, GeographicMapCellPosition cellPosition)
    {
        GeographicMapCellPosition geographicMapCellPosition = this.getCurrentGeographicMapCellPosition();
        Direction buildingDirection = GeographicMapDirectionUtil.getInstance().getDirectionFromCellPositionToAdjacentCellPosition(geographicMapCellPosition, cellPosition);
        AngleInfo angleInfo = this.getRotationAnimationInterface().getAngleInfoP();
        int angle = FrameUtil.getInstance().adjustAngleToFrameAngle(cast(int) (angleInfo.getAngle()) + 90);
        GameKeyEventFactory gameKeyEventFactory = GameKeyEventFactory.getInstance();
        if (buildingDirection is DirectionFactory.getInstance().UP) {
            this.rtsLayer2LogHelper.buildingAbove(this);
            if (angle > 180 && angle < 360) {
                this.rtsLayer2LogHelper.buildingChaseLeft(this, angle);
                this.getGameKeyEventList().add(gameKeyEventFactory.getInstanceForKey(this, Canvas.LEFT));
                if (angle <= 190) {
                    return true;
                }
            } else {
                this.rtsLayer2LogHelper.buildingChaseRight(this, angle);
                this.getGameKeyEventList().add(gameKeyEventFactory.getInstanceForKey(this, Canvas.RIGHT));
                if (angle >= 170) {
                    return true;
                }
            }
        } else if (buildingDirection is DirectionFactory.getInstance().DOWN) {
            this.rtsLayer2LogHelper.buildingDown(this);
            if (angle > 180 && angle < 360) {
                this.rtsLayer2LogHelper.buildingChaseLeft(this, angle);
                this.getGameKeyEventList().add(gameKeyEventFactory.getInstanceForKey(this, Canvas.RIGHT));
                if (angle > 315) {
                    return true;
                }
            } else {
                this.rtsLayer2LogHelper.buildingChaseRight(this, angle);
                this.getGameKeyEventList().add(gameKeyEventFactory.getInstanceForKey(this, Canvas.LEFT));
                if (angle < 45) {
                    return true;
                }
            }
        } else if (buildingDirection is DirectionFactory.getInstance().LEFT) {
            this.rtsLayer2LogHelper.buildingLeft();
            if (angle > 90 && angle < 270) {
                this.rtsLayer2LogHelper.buildingChaseDown(this, angle);
                this.getGameKeyEventList().add(gameKeyEventFactory.getInstanceForKey(this, Canvas.LEFT));
                if (angle < 135) {
                    return true;
                }
            } else {
                this.rtsLayer2LogHelper.buildingChaseUp(this, angle);
                this.getGameKeyEventList().add(gameKeyEventFactory.getInstanceForKey(this, Canvas.RIGHT));
                if (angle > 45) {
                    return true;
                }
            }
        } else if (buildingDirection is DirectionFactory.getInstance().RIGHT) {
            this.rtsLayer2LogHelper.buildingRight();
            if (angle > 90 && angle < 270) {
                this.rtsLayer2LogHelper.buildingChaseDown(this, angle);
                this.getGameKeyEventList().add(gameKeyEventFactory.getInstanceForKey(this, Canvas.RIGHT));
                if (angle > 225) {
                    return true;
                }
            } else {
                this.rtsLayer2LogHelper.buildingChaseUp(this, angle);
                this.getGameKeyEventList().add(gameKeyEventFactory.getInstanceForKey(this, Canvas.LEFT));
                if (angle < 315 && angle > 180) {
                    return true;
                }
            }
        } else {
            return true;
        }
        return false;
    }
    

    override BasicArrayList getSurroundingGeographicMapCellPositionList()
    {
        GeographicMapCompositeInterface geographicMapCompositeInterface = jcast!(GeographicMapCompositeInterface)(this.allBinaryGameLayerManagerP);
        BasicGeographicMap geographicMapInterface = geographicMapCompositeInterface.getGeographicMapInterface()[0];
        this.geographicMapCellPositionAreaBase.update(geographicMapInterface);
        return this.geographicMapCellPositionAreaBase.getSurroundingGeographicMapCellPositionList();
    }
    

    override void setSelected(bool selected)
    {
        super.setSelected(selected);
        if (this.debug_) {
            if (selected) {
                this.waypointLogHelperP = WaypointSelectedLogHelper.getInstance();
                this.waypoint2LogHelperP = Waypoint2SelectedLogHelper.getInstance();
                this.waypointRunnableLogHelperP = WaypointRunnableSelectedLogHelper.getInstance();
            } else {
                this.waypointLogHelperP = WaypointLogHelper.getInstance();
                this.waypoint2LogHelperP = Waypoint2LogHelper.getInstance();
                this.waypointRunnableLogHelperP = WaypointRunnableLogHelper.getInstance();
            }
        }
    }
    

    override void onDestroyed(DestroyedEvent destroyedEvent)
    {
        try {
            AllBinaryLayer layerInterface = destroyedEvent.getLayerInterface();
            if (layerInterface is this) {
                DestroyedEventHandler.getInstance().removeListener(this);
                WaypointBase waypoint = jcast!(WaypointBase)(this.getWaypointBehavior().getWaypoint());
                waypoint.reset();
            }
        } catch (JException e) {
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "onDestroyed", e);
        }
    }
}

