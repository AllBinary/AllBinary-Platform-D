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
module org_allbinary_game_layer_waypoint_VisualWaypointLayer;

import jall;
static import org_allbinary_game_layer_SelectionHudPaintable;
static import org_allbinary_animation_AnimationInterfaceFactoryInterface;
static import org_allbinary_animation_ProceduralAnimationInterfaceFactoryInterface;
static import org_allbinary_game_identification_Group;
static import org_allbinary_game_layer_PathFindingLayerInterface;
static import org_allbinary_graphics_Rectangle;
static import org_allbinary_game_multiplayer_layer_RemoteInfo;
static import org_allbinary_game_layer_waypoint_WaypointLayer;
static import org_allbinary_game_layer_waypoint_WaypointInfoHudPaintableSingleton;
static import org_allbinary_game_layer_waypoint_WaypointInfoHudPaintable;

class VisualWaypointLayer : org_allbinary_game_layer_waypoint_WaypointLayer.WaypointLayer
{
    alias SelectionHudPaintable = org_allbinary_game_layer_SelectionHudPaintable.SelectionHudPaintable;
    alias AnimationInterfaceFactoryInterface = org_allbinary_animation_AnimationInterfaceFactoryInterface.AnimationInterfaceFactoryInterface;
    alias ProceduralAnimationInterfaceFactoryInterface = org_allbinary_animation_ProceduralAnimationInterfaceFactoryInterface.ProceduralAnimationInterfaceFactoryInterface;
    alias Group = org_allbinary_game_identification_Group.Group;
    alias PathFindingLayerInterface = org_allbinary_game_layer_PathFindingLayerInterface.PathFindingLayerInterface;
    alias Rectangle = org_allbinary_graphics_Rectangle.Rectangle;
    alias RemoteInfo = org_allbinary_game_multiplayer_layer_RemoteInfo.RemoteInfo;
    alias WaypointLayer = org_allbinary_game_layer_waypoint_WaypointLayer.WaypointLayer;
    alias WaypointInfoHudPaintableSingleton = org_allbinary_game_layer_waypoint_WaypointInfoHudPaintableSingleton.WaypointInfoHudPaintableSingleton;
    alias WaypointInfoHudPaintable = org_allbinary_game_layer_waypoint_WaypointInfoHudPaintable.WaypointInfoHudPaintable;
    static if (__traits(hasMember, org_allbinary_game_layer_waypoint_WaypointLayer.WaypointLayer, "createHudPaintable") && __traits(getOverloads, org_allbinary_game_layer_waypoint_WaypointLayer.WaypointLayer, "createHudPaintable").length > 0) alias createHudPaintable = org_allbinary_game_layer_waypoint_WaypointLayer.WaypointLayer.createHudPaintable;
    static if (__traits(hasMember, org_allbinary_game_layer_waypoint_WaypointLayer.WaypointLayer, "getHudPaintable") && __traits(getOverloads, org_allbinary_game_layer_waypoint_WaypointLayer.WaypointLayer, "getHudPaintable").length > 0) alias getHudPaintable = org_allbinary_game_layer_waypoint_WaypointLayer.WaypointLayer.getHudPaintable;
    

    this(RemoteInfo remoteInfo, PathFindingLayerInterface parentLayer, Group[] groupInterface, string rootName, string name, AnimationInterfaceFactoryInterface animationInterfaceFactoryInterface, ProceduralAnimationInterfaceFactoryInterface proceduralAnimationInterfaceFactoryInterface, Rectangle rectangle, int x, int y)
    {
        super(remoteInfo, parentLayer, groupInterface, rootName, name, animationInterfaceFactoryInterface, proceduralAnimationInterfaceFactoryInterface, rectangle, x, y);
    }
    

    override SelectionHudPaintable createHudPaintable()
    {
        WaypointInfoHudPaintable rtsLayerHudPaintable = WaypointInfoHudPaintableSingleton.getInstance();
        rtsLayerHudPaintable.setBasicColorP(this.allBinaryGameLayerManagerP.getForegroundBasicColor());
        rtsLayerHudPaintable.setRtsLayer(this);
        return rtsLayerHudPaintable;
    }
    

    override SelectionHudPaintable getHudPaintable()
    {
        WaypointInfoHudPaintable rtsLayerHudPaintable = WaypointInfoHudPaintableSingleton.getInstance();
        return rtsLayerHudPaintable;
    }
}

