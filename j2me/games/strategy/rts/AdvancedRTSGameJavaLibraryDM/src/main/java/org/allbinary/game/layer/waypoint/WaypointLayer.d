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
module org_allbinary_game_layer_waypoint_WaypointLayer;

import jall;
static import javax_microedition_lcdui_Graphics;
static import org_allbinary_animation_AnimationInterfaceFactoryInterface;
static import org_allbinary_animation_ProceduralAnimationInterfaceFactoryInterface;
static import org_allbinary_game_health_Health;
static import org_allbinary_game_identification_Group;
static import org_allbinary_game_input_form_NullRTSFormInputFactory;
static import org_allbinary_game_layer_AdvancedRTSGameLayer;
static import org_allbinary_game_layer_AdvancedRTSProperties;
static import org_allbinary_game_layer_PathFindingLayerInterface;
static import org_allbinary_game_view_TileLayerPositionIntoViewPosition;
static import org_allbinary_graphics_Rectangle;
static import org_allbinary_layer_AllBinaryLayerManager;
static import org_allbinary_game_layer_RTSPlayerLayerInterface;
static import org_allbinary_game_multiplayer_layer_RemoteInfo;
static import org_allbinary_media_audio_AttackSound;
static import org_allbinary_game_layer_waypoint_CollidableWaypointBehavior;
static import org_allbinary_game_layer_waypoint_Waypoint;
static import org_allbinary_game_layer_waypoint_WaypointCellPositionHistory;

class WaypointLayer : org_allbinary_game_layer_AdvancedRTSGameLayer.AdvancedRTSGameLayer
{
    alias Graphics = javax_microedition_lcdui_Graphics.Graphics;
    alias AnimationInterfaceFactoryInterface = org_allbinary_animation_AnimationInterfaceFactoryInterface.AnimationInterfaceFactoryInterface;
    alias ProceduralAnimationInterfaceFactoryInterface = org_allbinary_animation_ProceduralAnimationInterfaceFactoryInterface.ProceduralAnimationInterfaceFactoryInterface;
    alias Health = org_allbinary_game_health_Health.Health;
    alias Group = org_allbinary_game_identification_Group.Group;
    alias NullRTSFormInputFactory = org_allbinary_game_input_form_NullRTSFormInputFactory.NullRTSFormInputFactory;
    alias AdvancedRTSGameLayer = org_allbinary_game_layer_AdvancedRTSGameLayer.AdvancedRTSGameLayer;
    alias AdvancedRTSProperties = org_allbinary_game_layer_AdvancedRTSProperties.AdvancedRTSProperties;
    alias PathFindingLayerInterface = org_allbinary_game_layer_PathFindingLayerInterface.PathFindingLayerInterface;
    alias TileLayerPositionIntoViewPosition = org_allbinary_game_view_TileLayerPositionIntoViewPosition.TileLayerPositionIntoViewPosition;
    alias Rectangle = org_allbinary_graphics_Rectangle.Rectangle;
    alias AllBinaryLayerManager = org_allbinary_layer_AllBinaryLayerManager.AllBinaryLayerManager;
    alias RTSPlayerLayerInterface = org_allbinary_game_layer_RTSPlayerLayerInterface.RTSPlayerLayerInterface;
    alias RemoteInfo = org_allbinary_game_multiplayer_layer_RemoteInfo.RemoteInfo;
    alias AttackSound = org_allbinary_media_audio_AttackSound.AttackSound;
    alias CollidableWaypointBehavior = org_allbinary_game_layer_waypoint_CollidableWaypointBehavior.CollidableWaypointBehavior;
    alias Waypoint = org_allbinary_game_layer_waypoint_Waypoint.Waypoint;
    alias WaypointCellPositionHistory = org_allbinary_game_layer_waypoint_WaypointCellPositionHistory.WaypointCellPositionHistory;
    static if (__traits(hasMember, org_allbinary_game_layer_AdvancedRTSGameLayer.AdvancedRTSGameLayer, "construct") && __traits(getOverloads, org_allbinary_game_layer_AdvancedRTSGameLayer.AdvancedRTSGameLayer, "construct").length > 0) alias construct = org_allbinary_game_layer_AdvancedRTSGameLayer.AdvancedRTSGameLayer.construct;
    static if (__traits(hasMember, org_allbinary_game_layer_AdvancedRTSGameLayer.AdvancedRTSGameLayer, "paint") && __traits(getOverloads, org_allbinary_game_layer_AdvancedRTSGameLayer.AdvancedRTSGameLayer, "paint").length > 0) alias paint = org_allbinary_game_layer_AdvancedRTSGameLayer.AdvancedRTSGameLayer.paint;
    static if (__traits(hasMember, org_allbinary_game_layer_AdvancedRTSGameLayer.AdvancedRTSGameLayer, "processTick") && __traits(getOverloads, org_allbinary_game_layer_AdvancedRTSGameLayer.AdvancedRTSGameLayer, "processTick").length > 0) alias processTick = org_allbinary_game_layer_AdvancedRTSGameLayer.AdvancedRTSGameLayer.processTick;
    static if (__traits(hasMember, org_allbinary_game_layer_AdvancedRTSGameLayer.AdvancedRTSGameLayer, "damage") && __traits(getOverloads, org_allbinary_game_layer_AdvancedRTSGameLayer.AdvancedRTSGameLayer, "damage").length > 0) alias damage = org_allbinary_game_layer_AdvancedRTSGameLayer.AdvancedRTSGameLayer.damage;
    static if (__traits(hasMember, org_allbinary_game_layer_AdvancedRTSGameLayer.AdvancedRTSGameLayer, "getDamage") && __traits(getOverloads, org_allbinary_game_layer_AdvancedRTSGameLayer.AdvancedRTSGameLayer, "getDamage").length > 0) alias getDamage = org_allbinary_game_layer_AdvancedRTSGameLayer.AdvancedRTSGameLayer.getDamage;
    static if (__traits(hasMember, org_allbinary_game_layer_AdvancedRTSGameLayer.AdvancedRTSGameLayer, "setDestroyed") && __traits(getOverloads, org_allbinary_game_layer_AdvancedRTSGameLayer.AdvancedRTSGameLayer, "setDestroyed").length > 0) alias setDestroyed = org_allbinary_game_layer_AdvancedRTSGameLayer.AdvancedRTSGameLayer.setDestroyed;
    static if (__traits(hasMember, org_allbinary_game_layer_AdvancedRTSGameLayer.AdvancedRTSGameLayer, "getType") && __traits(getOverloads, org_allbinary_game_layer_AdvancedRTSGameLayer.AdvancedRTSGameLayer, "getType").length > 0) alias getType = org_allbinary_game_layer_AdvancedRTSGameLayer.AdvancedRTSGameLayer.getType;
    static if (__traits(hasMember, org_allbinary_game_layer_AdvancedRTSGameLayer.AdvancedRTSGameLayer, "isSelfUpgradeable") && __traits(getOverloads, org_allbinary_game_layer_AdvancedRTSGameLayer.AdvancedRTSGameLayer, "isSelfUpgradeable").length > 0) alias isSelfUpgradeable = org_allbinary_game_layer_AdvancedRTSGameLayer.AdvancedRTSGameLayer.isSelfUpgradeable;
    

    this(RemoteInfo remoteInfo, PathFindingLayerInterface parentLayer, Group[] groupInterface, string rootName, string name, AnimationInterfaceFactoryInterface animationInterfaceFactoryInterface, ProceduralAnimationInterfaceFactoryInterface proceduralAnimationInterfaceFactoryInterface, Rectangle rectangle, int x, int y)
    {
        super(remoteInfo, parentLayer, AdvancedRTSProperties.createProperties(), groupInterface, rootName, name, new Health(1000), NullRTSFormInputFactory.getInstance(), animationInterfaceFactoryInterface, animationInterfaceFactoryInterface, animationInterfaceFactoryInterface, animationInterfaceFactoryInterface, animationInterfaceFactoryInterface, proceduralAnimationInterfaceFactoryInterface, rectangle, x, y, new TileLayerPositionIntoViewPosition());
        this.setCollidableInferface(new CollidableWaypointBehavior(true));
        this.getWaypointBehavior().setWaypoint(new Waypoint(this, AttackSound.getInstance()));
        this.setAnimationInterface(this.indexedButShouldBeRotationAnimationInterface);
    }
    

    override void construct(RTSPlayerLayerInterface rtsPlayerLayerInterface)
    {
        this.percentCompleteP = 100;
        this.initVisibility(rtsPlayerLayerInterface);
    }
    

    override void paint(Graphics graphics)
    {
        if (this.isVisible()) {
            super.paint(graphics);
        }
    }
    

    override void processTick(AllBinaryLayerManager allBinaryLayerManager)
    {
        try {
            this.indexedButShouldBeRotationAnimationInterface.nextFrame();
        } catch (JException e) {
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "processTick", e);
        }
    }
    

    override void damage(int damage, int damageType)
    {
    }
    

    override int getDamage(int damageType)
    {
        return 0;
    }
    

    override void setDestroyed(bool destroyed)
    {
        super.setDestroyed(destroyed);
        if (this.isDestroyed()) {
            WaypointCellPositionHistory.getInstance().removeLayer(this);
        }
    }
    

    override int getType()
    {
        return WaypointLayer.getStaticType();
    }
    

    static int getStaticType()
    {
        return 4;
    }
    

    override bool isSelfUpgradeable()
    {
        return false;
    }
}

