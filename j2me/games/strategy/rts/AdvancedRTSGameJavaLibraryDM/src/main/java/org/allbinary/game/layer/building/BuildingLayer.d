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
module org_allbinary_game_layer_building_BuildingLayer;

import jall;
static import javax_microedition_lcdui_Graphics;
static import org_allbinary_ag_weapon_media_audio_ExplosionBasicSound;
static import org_allbinary_animation_NullAnimationFactory;
static import org_allbinary_animation_NullIndexedAnimationFactory;
static import org_allbinary_game_identification_GroupFactory;
static import org_allbinary_game_input_form_NullRTSFormInputFactory;
static import org_allbinary_game_input_form_RTSFormInput;
static import org_allbinary_game_input_form_VisibleCellPositionsSingleton;
static import org_allbinary_game_layer_AdvancedRTSGameLayer;
static import org_allbinary_game_layer_AdvancedRTSPlayerLayerInterface;
static import org_allbinary_game_layer_AdvancedRTSProperties;
static import org_allbinary_game_layer_CollidableRTSBehavior;
static import org_allbinary_game_layer_RTSLayerUtil;
static import org_allbinary_game_layer_RTSPlayerLayerInterface;
static import org_allbinary_game_layer_SelectionHudPaintable;
static import org_allbinary_game_layer_waypoint_Waypoint;
static import org_allbinary_game_view_TileLayerPositionIntoViewPosition;
static import org_allbinary_graphics_RectangleFactory;
static import org_allbinary_logic_string_StringUtil;
static import org_allbinary_util_BasicArrayList;
static import org_allbinary_util_BasicArrayListD;
static import org_allbinary_animation_AnimationInterfaceFactoryInterface;
static import org_allbinary_animation_ProceduralAnimationInterfaceFactoryInterface;
static import org_allbinary_animation_RotationAnimationInterfaceCompositeInterface;
static import org_allbinary_direction_Direction;
static import org_allbinary_direction_DirectionFactory;
static import org_allbinary_game_combat_damage_DamageFloaters;
static import org_allbinary_game_health_Health;
static import org_allbinary_game_identification_Group;
static import org_allbinary_game_layer_GeographicMapCellPositionAreaBase;
static import org_allbinary_game_layer_NullPathFindingLayer;
static import org_allbinary_game_tracking_TrackingEvent;
static import org_allbinary_game_tracking_TrackingEventHandler;
static import org_allbinary_game_tracking_TrackingEventListenerInterface;
static import org_allbinary_graphics_Rectangle;
static import org_allbinary_graphics_paint_Paintable;
static import org_allbinary_layer_AllBinaryLayerManager;
static import org_allbinary_media_audio_SecondaryPlayerQueueFactory;
static import org_allbinary_media_audio_SelectSound;
static import org_allbinary_media_graphics_geography_map_GeographicMapCellPosition;
static import org_allbinary_media_graphics_geography_map_GeographicMapDirectionUtil;
static import org_allbinary_media_graphics_geography_map_drop_DropCellPositionHistory;
static import org_allbinary_time_TimeDelayHelper;
static import org_allbinary_util_BasicArrayListS;
static import org_allbinary_game_multiplayer_layer_RemoteInfo;
static import org_allbinary_util_ABHashtable;
static import org_allbinary_animation_RotationAnimation;
static import org_allbinary_game_layer_building_SimulatedBuildingPropertiesFactory;
static import org_allbinary_game_layer_building_BuildingPropertiesFactory;
static import org_allbinary_game_layer_building_BuildingInfoHudPaintable;

class BuildingLayer : org_allbinary_game_layer_AdvancedRTSGameLayer.AdvancedRTSGameLayer, org_allbinary_animation_RotationAnimationInterfaceCompositeInterface.RotationAnimationInterfaceCompositeInterface, org_allbinary_game_tracking_TrackingEventListenerInterface.TrackingEventListenerInterface
{
    alias Graphics = javax_microedition_lcdui_Graphics.Graphics;
    alias ExplosionBasicSound = org_allbinary_ag_weapon_media_audio_ExplosionBasicSound.ExplosionBasicSound;
    alias NullAnimationFactory = org_allbinary_animation_NullAnimationFactory.NullAnimationFactory;
    alias NullIndexedAnimationFactory = org_allbinary_animation_NullIndexedAnimationFactory.NullIndexedAnimationFactory;
    alias GroupFactory = org_allbinary_game_identification_GroupFactory.GroupFactory;
    alias NullRTSFormInputFactory = org_allbinary_game_input_form_NullRTSFormInputFactory.NullRTSFormInputFactory;
    alias RTSFormInput = org_allbinary_game_input_form_RTSFormInput.RTSFormInput;
    alias VisibleCellPositionsSingleton = org_allbinary_game_input_form_VisibleCellPositionsSingleton.VisibleCellPositionsSingleton;
    alias AdvancedRTSGameLayer = org_allbinary_game_layer_AdvancedRTSGameLayer.AdvancedRTSGameLayer;
    alias AdvancedRTSPlayerLayerInterface = org_allbinary_game_layer_AdvancedRTSPlayerLayerInterface.AdvancedRTSPlayerLayerInterface;
    alias AdvancedRTSProperties = org_allbinary_game_layer_AdvancedRTSProperties.AdvancedRTSProperties;
    alias CollidableRTSBehavior = org_allbinary_game_layer_CollidableRTSBehavior.CollidableRTSBehavior;
    alias RTSLayerUtil = org_allbinary_game_layer_RTSLayerUtil.RTSLayerUtil;
    alias RTSPlayerLayerInterface = org_allbinary_game_layer_RTSPlayerLayerInterface.RTSPlayerLayerInterface;
    alias SelectionHudPaintable = org_allbinary_game_layer_SelectionHudPaintable.SelectionHudPaintable;
    alias Waypoint = org_allbinary_game_layer_waypoint_Waypoint.Waypoint;
    alias TileLayerPositionIntoViewPosition = org_allbinary_game_view_TileLayerPositionIntoViewPosition.TileLayerPositionIntoViewPosition;
    alias RectangleFactory = org_allbinary_graphics_RectangleFactory.RectangleFactory;
    alias StringUtil = org_allbinary_logic_string_StringUtil.StringUtil;
    alias BasicArrayList = org_allbinary_util_BasicArrayList.BasicArrayList;
    alias BasicArrayListD = org_allbinary_util_BasicArrayListD.BasicArrayListD;
    alias AnimationInterfaceFactoryInterface = org_allbinary_animation_AnimationInterfaceFactoryInterface.AnimationInterfaceFactoryInterface;
    alias ProceduralAnimationInterfaceFactoryInterface = org_allbinary_animation_ProceduralAnimationInterfaceFactoryInterface.ProceduralAnimationInterfaceFactoryInterface;
    alias RotationAnimationInterfaceCompositeInterface = org_allbinary_animation_RotationAnimationInterfaceCompositeInterface.RotationAnimationInterfaceCompositeInterface;
    alias Direction = org_allbinary_direction_Direction.Direction;
    alias DirectionFactory = org_allbinary_direction_DirectionFactory.DirectionFactory;
    alias DamageFloaters = org_allbinary_game_combat_damage_DamageFloaters.DamageFloaters;
    alias Health = org_allbinary_game_health_Health.Health;
    alias Group = org_allbinary_game_identification_Group.Group;
    alias GeographicMapCellPositionAreaBase = org_allbinary_game_layer_GeographicMapCellPositionAreaBase.GeographicMapCellPositionAreaBase;
    alias NullPathFindingLayer = org_allbinary_game_layer_NullPathFindingLayer.NullPathFindingLayer;
    alias TrackingEvent = org_allbinary_game_tracking_TrackingEvent.TrackingEvent;
    alias TrackingEventHandler = org_allbinary_game_tracking_TrackingEventHandler.TrackingEventHandler;
    alias TrackingEventListenerInterface = org_allbinary_game_tracking_TrackingEventListenerInterface.TrackingEventListenerInterface;
    alias Rectangle = org_allbinary_graphics_Rectangle.Rectangle;
    alias Paintable = org_allbinary_graphics_paint_Paintable.Paintable;
    alias AllBinaryLayerManager = org_allbinary_layer_AllBinaryLayerManager.AllBinaryLayerManager;
    alias SecondaryPlayerQueueFactory = org_allbinary_media_audio_SecondaryPlayerQueueFactory.SecondaryPlayerQueueFactory;
    alias SelectSound = org_allbinary_media_audio_SelectSound.SelectSound;
    alias GeographicMapCellPosition = org_allbinary_media_graphics_geography_map_GeographicMapCellPosition.GeographicMapCellPosition;
    alias GeographicMapDirectionUtil = org_allbinary_media_graphics_geography_map_GeographicMapDirectionUtil.GeographicMapDirectionUtil;
    alias DropCellPositionHistory = org_allbinary_media_graphics_geography_map_drop_DropCellPositionHistory.DropCellPositionHistory;
    alias TimeDelayHelper = org_allbinary_time_TimeDelayHelper.TimeDelayHelper;
    alias BasicArrayListS = org_allbinary_util_BasicArrayListS.BasicArrayListS;
    alias RemoteInfo = org_allbinary_game_multiplayer_layer_RemoteInfo.RemoteInfo;
    alias ABHashtable = org_allbinary_util_ABHashtable.ABHashtable;
    alias RotationAnimation = org_allbinary_animation_RotationAnimation.RotationAnimation;
    alias SimulatedBuildingPropertiesFactory = org_allbinary_game_layer_building_SimulatedBuildingPropertiesFactory.SimulatedBuildingPropertiesFactory;
    alias BuildingPropertiesFactory = org_allbinary_game_layer_building_BuildingPropertiesFactory.BuildingPropertiesFactory;
    alias BuildingInfoHudPaintable = org_allbinary_game_layer_building_BuildingInfoHudPaintable.BuildingInfoHudPaintable;
    private int buildingLevelCost;
    private int productivity;
    private int efficiency;
    private int efficiencyPerLevel;
    private TrackingEvent trackingEvent;
    private DamageFloaters damageFloaters;
    private Paintable damageFloatersPaintableInterface;
    private Paintable healthBar;
    private ABHashtable pathsHashtable;
    bool local;
    TimeDelayHelper timeDelayHelper;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_BuildingLayer()
{
    this.timeDelayHelper = new TimeDelayHelper(3000);
}
    static if (__traits(hasMember, org_allbinary_game_layer_AdvancedRTSGameLayer.AdvancedRTSGameLayer, "createSimulated") && __traits(getOverloads, org_allbinary_game_layer_AdvancedRTSGameLayer.AdvancedRTSGameLayer, "createSimulated").length > 0) alias createSimulated = org_allbinary_game_layer_AdvancedRTSGameLayer.AdvancedRTSGameLayer.createSimulated;
    static if (__traits(hasMember, org_allbinary_game_layer_AdvancedRTSGameLayer.AdvancedRTSGameLayer, "initVisibility") && __traits(getOverloads, org_allbinary_game_layer_AdvancedRTSGameLayer.AdvancedRTSGameLayer, "initVisibility").length > 0) alias initVisibility = org_allbinary_game_layer_AdvancedRTSGameLayer.AdvancedRTSGameLayer.initVisibility;
    static if (__traits(hasMember, org_allbinary_game_layer_AdvancedRTSGameLayer.AdvancedRTSGameLayer, "construct") && __traits(getOverloads, org_allbinary_game_layer_AdvancedRTSGameLayer.AdvancedRTSGameLayer, "construct").length > 0) alias construct = org_allbinary_game_layer_AdvancedRTSGameLayer.AdvancedRTSGameLayer.construct;
    static if (__traits(hasMember, org_allbinary_game_layer_AdvancedRTSGameLayer.AdvancedRTSGameLayer, "onMovement") && __traits(getOverloads, org_allbinary_game_layer_AdvancedRTSGameLayer.AdvancedRTSGameLayer, "onMovement").length > 0) alias onMovement = org_allbinary_game_layer_AdvancedRTSGameLayer.AdvancedRTSGameLayer.onMovement;
    static if (__traits(hasMember, org_allbinary_game_layer_AdvancedRTSGameLayer.AdvancedRTSGameLayer, "processBuiltTick") && __traits(getOverloads, org_allbinary_game_layer_AdvancedRTSGameLayer.AdvancedRTSGameLayer, "processBuiltTick").length > 0) alias processBuiltTick = org_allbinary_game_layer_AdvancedRTSGameLayer.AdvancedRTSGameLayer.processBuiltTick;
    static if (__traits(hasMember, org_allbinary_game_layer_AdvancedRTSGameLayer.AdvancedRTSGameLayer, "getCost") && __traits(getOverloads, org_allbinary_game_layer_AdvancedRTSGameLayer.AdvancedRTSGameLayer, "getCost").length > 0) alias getCost = org_allbinary_game_layer_AdvancedRTSGameLayer.AdvancedRTSGameLayer.getCost;
    static if (__traits(hasMember, org_allbinary_game_layer_AdvancedRTSGameLayer.AdvancedRTSGameLayer, "getDowngradeCost") && __traits(getOverloads, org_allbinary_game_layer_AdvancedRTSGameLayer.AdvancedRTSGameLayer, "getDowngradeCost").length > 0) alias getDowngradeCost = org_allbinary_game_layer_AdvancedRTSGameLayer.AdvancedRTSGameLayer.getDowngradeCost;
    static if (__traits(hasMember, org_allbinary_game_layer_AdvancedRTSGameLayer.AdvancedRTSGameLayer, "getUpgradeCost") && __traits(getOverloads, org_allbinary_game_layer_AdvancedRTSGameLayer.AdvancedRTSGameLayer, "getUpgradeCost").length > 0) alias getUpgradeCost = org_allbinary_game_layer_AdvancedRTSGameLayer.AdvancedRTSGameLayer.getUpgradeCost;
    static if (__traits(hasMember, org_allbinary_game_layer_AdvancedRTSGameLayer.AdvancedRTSGameLayer, "downgrade") && __traits(getOverloads, org_allbinary_game_layer_AdvancedRTSGameLayer.AdvancedRTSGameLayer, "downgrade").length > 0) alias downgrade = org_allbinary_game_layer_AdvancedRTSGameLayer.AdvancedRTSGameLayer.downgrade;
    static if (__traits(hasMember, org_allbinary_game_layer_AdvancedRTSGameLayer.AdvancedRTSGameLayer, "upgrade") && __traits(getOverloads, org_allbinary_game_layer_AdvancedRTSGameLayer.AdvancedRTSGameLayer, "upgrade").length > 0) alias upgrade = org_allbinary_game_layer_AdvancedRTSGameLayer.AdvancedRTSGameLayer.upgrade;
    static if (__traits(hasMember, org_allbinary_game_layer_AdvancedRTSGameLayer.AdvancedRTSGameLayer, "getMoveOutOfBuildAreaPath") && __traits(getOverloads, org_allbinary_game_layer_AdvancedRTSGameLayer.AdvancedRTSGameLayer, "getMoveOutOfBuildAreaPath").length > 0) alias getMoveOutOfBuildAreaPath = org_allbinary_game_layer_AdvancedRTSGameLayer.AdvancedRTSGameLayer.getMoveOutOfBuildAreaPath;
    static if (__traits(hasMember, org_allbinary_game_layer_AdvancedRTSGameLayer.AdvancedRTSGameLayer, "getEndGeographicMapCellPositionList") && __traits(getOverloads, org_allbinary_game_layer_AdvancedRTSGameLayer.AdvancedRTSGameLayer, "getEndGeographicMapCellPositionList").length > 0) alias getEndGeographicMapCellPositionList = org_allbinary_game_layer_AdvancedRTSGameLayer.AdvancedRTSGameLayer.getEndGeographicMapCellPositionList;
    static if (__traits(hasMember, org_allbinary_game_layer_AdvancedRTSGameLayer.AdvancedRTSGameLayer, "shouldHandleStartSameAsEnd") && __traits(getOverloads, org_allbinary_game_layer_AdvancedRTSGameLayer.AdvancedRTSGameLayer, "shouldHandleStartSameAsEnd").length > 0) alias shouldHandleStartSameAsEnd = org_allbinary_game_layer_AdvancedRTSGameLayer.AdvancedRTSGameLayer.shouldHandleStartSameAsEnd;
    static if (__traits(hasMember, org_allbinary_game_layer_AdvancedRTSGameLayer.AdvancedRTSGameLayer, "paint") && __traits(getOverloads, org_allbinary_game_layer_AdvancedRTSGameLayer.AdvancedRTSGameLayer, "paint").length > 0) alias paint = org_allbinary_game_layer_AdvancedRTSGameLayer.AdvancedRTSGameLayer.paint;
    static if (__traits(hasMember, org_allbinary_game_layer_AdvancedRTSGameLayer.AdvancedRTSGameLayer, "damage") && __traits(getOverloads, org_allbinary_game_layer_AdvancedRTSGameLayer.AdvancedRTSGameLayer, "damage").length > 0) alias damage = org_allbinary_game_layer_AdvancedRTSGameLayer.AdvancedRTSGameLayer.damage;
    static if (__traits(hasMember, org_allbinary_game_layer_AdvancedRTSGameLayer.AdvancedRTSGameLayer, "getDamage") && __traits(getOverloads, org_allbinary_game_layer_AdvancedRTSGameLayer.AdvancedRTSGameLayer, "getDamage").length > 0) alias getDamage = org_allbinary_game_layer_AdvancedRTSGameLayer.AdvancedRTSGameLayer.getDamage;
    static if (__traits(hasMember, org_allbinary_game_layer_AdvancedRTSGameLayer.AdvancedRTSGameLayer, "setDestroyed") && __traits(getOverloads, org_allbinary_game_layer_AdvancedRTSGameLayer.AdvancedRTSGameLayer, "setDestroyed").length > 0) alias setDestroyed = org_allbinary_game_layer_AdvancedRTSGameLayer.AdvancedRTSGameLayer.setDestroyed;
    static if (__traits(hasMember, org_allbinary_game_layer_AdvancedRTSGameLayer.AdvancedRTSGameLayer, "createHudPaintable") && __traits(getOverloads, org_allbinary_game_layer_AdvancedRTSGameLayer.AdvancedRTSGameLayer, "createHudPaintable").length > 0) alias createHudPaintable = org_allbinary_game_layer_AdvancedRTSGameLayer.AdvancedRTSGameLayer.createHudPaintable;
    static if (__traits(hasMember, org_allbinary_game_layer_AdvancedRTSGameLayer.AdvancedRTSGameLayer, "getHudPaintable") && __traits(getOverloads, org_allbinary_game_layer_AdvancedRTSGameLayer.AdvancedRTSGameLayer, "getHudPaintable").length > 0) alias getHudPaintable = org_allbinary_game_layer_AdvancedRTSGameLayer.AdvancedRTSGameLayer.getHudPaintable;
    static if (__traits(hasMember, org_allbinary_game_layer_AdvancedRTSGameLayer.AdvancedRTSGameLayer, "getType") && __traits(getOverloads, org_allbinary_game_layer_AdvancedRTSGameLayer.AdvancedRTSGameLayer, "getType").length > 0) alias getType = org_allbinary_game_layer_AdvancedRTSGameLayer.AdvancedRTSGameLayer.getType;
    static if (__traits(hasMember, org_allbinary_game_layer_AdvancedRTSGameLayer.AdvancedRTSGameLayer, "getRotationAnimationInterface") && __traits(getOverloads, org_allbinary_game_layer_AdvancedRTSGameLayer.AdvancedRTSGameLayer, "getRotationAnimationInterface").length > 0) alias getRotationAnimationInterface = org_allbinary_game_layer_AdvancedRTSGameLayer.AdvancedRTSGameLayer.getRotationAnimationInterface;
    static if (__traits(hasMember, org_allbinary_game_layer_AdvancedRTSGameLayer.AdvancedRTSGameLayer, "setFrame") && __traits(getOverloads, org_allbinary_game_layer_AdvancedRTSGameLayer.AdvancedRTSGameLayer, "setFrame").length > 0) alias setFrame = org_allbinary_game_layer_AdvancedRTSGameLayer.AdvancedRTSGameLayer.setFrame;
    

    static BuildingLayer createSimulated()
    {
        AnimationInterfaceFactoryInterface nullAnimationInterfaceFactoryInterface = NullAnimationFactory.getFactoryInstance();
        AnimationInterfaceFactoryInterface nullIndexedAnimationInterfaceFactoryInterface = NullIndexedAnimationFactory.getFactoryInstance();
        return new BuildingLayer(RemoteInfo.REMOTE_INFO, SimulatedBuildingPropertiesFactory.getInstance(), AdvancedRTSProperties.createPropertiesSimulated(), GroupFactory.getInstance().NULL_GROUP_ARRAY, StringUtil.getInstance().EMPTY_STRING, StringUtil.getInstance().EMPTY_STRING, Health.NULL_HEALTH, NullRTSFormInputFactory.getInstance(), nullAnimationInterfaceFactoryInterface, nullIndexedAnimationInterfaceFactoryInterface, nullAnimationInterfaceFactoryInterface, nullAnimationInterfaceFactoryInterface, nullIndexedAnimationInterfaceFactoryInterface, NullIndexedAnimationFactory.getFactoryInstance(), RectangleFactory.SINGLETON, 0, 0);
    }
    

    this(RemoteInfo remoteInfo, BuildingPropertiesFactory buildingPropertiesFactory, AdvancedRTSProperties advancedRTSProperties, Group[] groupInterface, string rootName, string name, Health healthInterface, RTSFormInput rtsFormInput, AnimationInterfaceFactoryInterface animationInterfaceFactoryInterface, AnimationInterfaceFactoryInterface emptyAnimationInterfaceFactoryInterface, AnimationInterfaceFactoryInterface baseAnimationInterfaceFactoryInterface, AnimationInterfaceFactoryInterface buildAnimationInterfaceFactoryInterface, AnimationInterfaceFactoryInterface verticleBuildAnimationInterfaceFactoryInterface, ProceduralAnimationInterfaceFactoryInterface proceduralAnimationInterfaceFactoryInterface, Rectangle rectangle, int x, int y)
    {
        super(remoteInfo, NullPathFindingLayer.NULL_PATH_FINDING_LAYER, advancedRTSProperties, groupInterface, rootName, name, healthInterface, rtsFormInput, animationInterfaceFactoryInterface, emptyAnimationInterfaceFactoryInterface, baseAnimationInterfaceFactoryInterface, buildAnimationInterfaceFactoryInterface, verticleBuildAnimationInterfaceFactoryInterface, proceduralAnimationInterfaceFactoryInterface, rectangle, x, y, new TileLayerPositionIntoViewPosition());
        this.jfields_BuildingLayer();
        this.setCollidableInferface(new CollidableRTSBehavior(true));
        this.getWaypointBehavior().setWaypoint(new Waypoint(this, SelectSound.getInstance()));
        this.damageFloaters = buildingPropertiesFactory.getDamageFloaters(this);
        this.damageFloatersPaintableInterface = buildingPropertiesFactory.damageFloatersPaintableInterface;
        this.healthBar = buildingPropertiesFactory.getHealthBar(this);
        this.pathsHashtable = buildingPropertiesFactory.getHashtable();
        this.setMaxLevel(30);
        this.setProductivity(1);
        this.setEfficiency(this.calculateEfficiency());
        this.efficiencyPerLevel = buildingPropertiesFactory.getEfficiencyPerLevel(this);
        this.efficiency = this.efficiencyPerLevel;
        this.generateMoveOutOfBuildAreaPaths();
        this.trackingEvent = buildingPropertiesFactory.getTrackingEvent(this);
    }
    

    override void initVisibility(RTSPlayerLayerInterface rtsPlayerLayerInterface)
    {
        AdvancedRTSPlayerLayerInterface advancedRTSPlayerLayerInterface = jcast!(AdvancedRTSPlayerLayerInterface)(rtsPlayerLayerInterface);
        if (advancedRTSPlayerLayerInterface.isLocalPlayer()) {
            this.local = true;
            this.addVisibility();
        } else {
            this.local = false;
        }
        super.initVisibility(rtsPlayerLayerInterface);
    }
    

    override void construct(RTSPlayerLayerInterface rtsPlayerLayerInterface)
    {
        super.construct(rtsPlayerLayerInterface);
        TrackingEventHandler.getInstance().addListenerInterface(this);
    }
    

    override void onMovement(TrackingEvent trackingEvent)
    {
        try {
            AdvancedRTSGameLayer layerInterface = jcast!(AdvancedRTSGameLayer)(trackingEvent.getLayerInterface());
            if (layerInterface.getGroupInterface()[0] != this.getGroupInterface()[0]) {
                layerInterface.onMovementFound(this.trackingEvent);
            }
        } catch (JException e) {
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "onMovement", e);
        }
    }
    

    override void processBuiltTick(AllBinaryLayerManager allBinaryLayerManager)
    {
        if (this.getHealthInterface().isDamaged()) {
            this.setAnimationInterface(this.destroyAnimationInterface);
        }
        if (!this.getHealthInterface().isAlive()) {
            if (this.isReadyForExplosion()) {
                int currentFrame = this.destroyAnimationInterface.getFrame();
                int size = this.destroyAnimationInterface.getSize() - 1;
                if (currentFrame == size && !this.timeDelayHelper.isTimeTNT()) {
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
                this.timeDelayHelper.setStartTimeTNT();
                this.setReadyForExplosion(true);
            }
        } else {
            super.processBuiltTick(allBinaryLayerManager);
        }
        this.indexedButShouldBeRotationAnimationInterface.nextFrame();
    }
    

    private int calculateEfficiency()
    {
        return this.efficiencyPerLevel;
    }
    

    override int getCost()
    {
        long total = RTSLayerUtil.getInstance().getCostExponential(cast(long) ((this.getLevel() * this.getBuildingLevelCost())));
        return cast(int) (total);
    }
    

    override int getDowngradeCost()
    {
        long downgradeCost = RTSLayerUtil.getInstance().getCostExponential(cast(long) (((this.getLevel() - 1) * this.getBuildingLevelCost())));
        this.logUtil.putF("Cost: " ~ jstr(downgradeCost), this, "getDowngradeCost");
        return cast(int) (downgradeCost) * 9 / 10;
    }
    

    override int getUpgradeCost()
    {
        long upgradeCost = RTSLayerUtil.getInstance().getCostExponential(cast(long) (((this.getLevel() + 1) * this.getBuildingLevelCost())));
        return cast(int) (upgradeCost);
    }
    

    override void downgrade()
    {
        super.downgrade();
        this.setProductivity(this.getProductivity() - 1);
        this.setEfficiency(this.getEfficiency() - this.calculateEfficiency());
        this.getHealthInterface().setMaxHealth(this.getHealthInterface().getMaxHealth() - ((this.getLevel() + 1) * 100));
    }
    

    override void upgrade()
    {
        super.upgrade();
        this.setProductivity(this.getProductivity() + 1);
        this.setEfficiency(this.getEfficiency() + this.calculateEfficiency());
        this.getHealthInterface().setMaxHealth(this.getHealthInterface().getMaxHealth() + (this.getLevel() * 100));
    }
    

    private int getBuildingLevelCost()
    {
        return this.buildingLevelCost;
    }
    

    void setBuildingLevelCost(int buildingLevelCost)
    {
        this.buildingLevelCost = buildingLevelCost;
    }
    

    int getProductivity()
    {
        return this.productivity;
    }
    

    void setProductivity(int productivity)
    {
        this.productivity = productivity;
    }
    

    int getEfficiency()
    {
        return this.efficiency;
    }
    

    void setEfficiency(int efficiency)
    {
        this.efficiency = efficiency;
    }
    

    private void generateMoveOutOfBuildAreaPaths()
    {
        BasicArrayList occupyList = this.geographicMapCellPositionAreaBase.getOccupyingGeographicMapCellPositionList();
        BasicArrayList surroundList = this.geographicMapCellPositionAreaBase.getSurroundingGeographicMapCellPositionList();
        Direction NO_DIRECTION = DirectionFactory.getInstance().NO_DIRECTION;
        GeographicMapDirectionUtil geographicMapDirectionUtil = GeographicMapDirectionUtil.getInstance();
        BasicArrayList pathsList;
        GeographicMapCellPosition occupyGeographicMapCellPosition;
        GeographicMapCellPosition surroundGeographicMapCellPosition;
        BasicArrayList list;
        for (int index2 = occupyList.size() - 1; index2 >= 0; index2--) {
            pathsList = new BasicArrayListD();
            occupyGeographicMapCellPosition = jcast!(GeographicMapCellPosition)(occupyList.get(index2));
            for (int index = surroundList.size() - 1; index >= 0; index--) {
                surroundGeographicMapCellPosition = jcast!(GeographicMapCellPosition)(surroundList.get(index));
                if (geographicMapDirectionUtil.getEightDirectionFromCellPositionToAdjacentCellPosition(surroundGeographicMapCellPosition, occupyGeographicMapCellPosition) !is NO_DIRECTION) {
                    list = new BasicArrayListS(1);
                    list.add(surroundGeographicMapCellPosition);
                    pathsList.add(list);
                }
            }
            this.pathsHashtable.put(occupyGeographicMapCellPosition, pathsList);
        }
    }
    

    override BasicArrayList getMoveOutOfBuildAreaPath(GeographicMapCellPosition geographicMapCellPosition)
    {
        BasicArrayList pathsList = jcast!(BasicArrayList)(this.pathsHashtable.get(geographicMapCellPosition));
        return pathsList;
    }
    

    override BasicArrayList getEndGeographicMapCellPositionList()
    {
        return this.geographicMapCellPositionAreaBase.getSurroundingGeographicMapCellPositionList();
    }
    

    override bool shouldHandleStartSameAsEnd()
    {
        return false;
    }
    

    override void paint(Graphics graphics)
    {
        if (this.isVisible()) {
            super.paint(graphics);
            this.damageFloatersPaintableInterface.paint(graphics);
            this.healthBar.paint(graphics);
        }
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
    

    void addVisibility()
    {
        GeographicMapCellPositionAreaBase geographicMapCellPositionArea = this.geographicMapCellPositionAreaBase;
        BasicArrayList occupyList = geographicMapCellPositionArea.getOccupyingGeographicMapCellPositionList();
        VisibleCellPositionsSingleton.getInstance().addStationaryCellPositions(occupyList);
        BasicArrayList surroundList = geographicMapCellPositionArea.getSurroundingGeographicMapCellPositionList();
        VisibleCellPositionsSingleton.getInstance().addStationaryCellPositions(surroundList);
    }
    

    void removeVisibility()
    {
        BasicArrayList occupyList = this.geographicMapCellPositionAreaBase.getOccupyingGeographicMapCellPositionList();
        VisibleCellPositionsSingleton.getInstance().removeStationaryCellPositions(occupyList);
        BasicArrayList surroundList = this.geographicMapCellPositionAreaBase.getSurroundingGeographicMapCellPositionList();
        VisibleCellPositionsSingleton.getInstance().removeStationaryCellPositions(surroundList);
    }
    

    override void setDestroyed(bool destroyed)
    {
        super.setDestroyed(destroyed);
        if (this.isDestroyed()) {
            DropCellPositionHistory.getInstance().removeAll(this);
            TrackingEventHandler.getInstance().removeListener(this);
            if (this.local) {
                this.removeVisibility();
            }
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
    

    override SelectionHudPaintable createHudPaintable()
    {
        BuildingInfoHudPaintable buildingInfoHudPaintable = BuildingInfoHudPaintable.getInstance();
        buildingInfoHudPaintable.setBasicColorP(this.allBinaryGameLayerManagerP.getForegroundBasicColor());
        buildingInfoHudPaintable.setRtsLayer(this);
        return buildingInfoHudPaintable;
    }
    

    override SelectionHudPaintable getHudPaintable()
    {
        BuildingInfoHudPaintable buildingInfoHudPaintable = BuildingInfoHudPaintable.getInstance();
        return buildingInfoHudPaintable;
    }
    

    override int getType()
    {
        return BuildingLayer.getStaticType();
    }
    

    static int getStaticType()
    {
        return 2;
    }
    

    override RotationAnimation getRotationAnimationInterface()
    {
        return super.getRotationAnimationInterface();
    }
    

    override void setFrame(int index)
    {
        super.setFrame(index);
    }
}

