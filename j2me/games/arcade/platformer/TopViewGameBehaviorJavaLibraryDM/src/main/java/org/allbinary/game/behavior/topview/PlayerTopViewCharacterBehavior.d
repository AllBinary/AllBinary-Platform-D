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
module org_allbinary_game_behavior_topview_PlayerTopViewCharacterBehavior;

import jall;
static import org_allbinary_direction_Direction;
static import org_allbinary_game_layer_AllBinaryTiledLayer;
static import org_allbinary_game_tracking_TrackingEventCircularStaticPool;
static import org_allbinary_game_tracking_TrackingEventHandler;
static import org_allbinary_graphics_displayable_DisplayInfoSingleton;
static import org_allbinary_layer_AllBinaryLayer;
static import org_allbinary_logic_communication_log_LogUtil;
static import org_allbinary_media_graphics_geography_map_BasicGeographicMap;
static import org_allbinary_media_graphics_geography_map_BasicGeographicMapUtil;
static import org_allbinary_media_graphics_geography_map_GeographicMapCellPosition;
static import org_allbinary_game_behavior_topview_TopViewCharacterBehavior;

class PlayerTopViewCharacterBehavior : org_allbinary_game_behavior_topview_TopViewCharacterBehavior.TopViewCharacterBehavior
{
    alias Direction = org_allbinary_direction_Direction.Direction;
    alias AllBinaryTiledLayer = org_allbinary_game_layer_AllBinaryTiledLayer.AllBinaryTiledLayer;
    alias TrackingEventCircularStaticPool = org_allbinary_game_tracking_TrackingEventCircularStaticPool.TrackingEventCircularStaticPool;
    alias TrackingEventHandler = org_allbinary_game_tracking_TrackingEventHandler.TrackingEventHandler;
    alias DisplayInfoSingleton = org_allbinary_graphics_displayable_DisplayInfoSingleton.DisplayInfoSingleton;
    alias AllBinaryLayer = org_allbinary_layer_AllBinaryLayer.AllBinaryLayer;
    alias LogUtil = org_allbinary_logic_communication_log_LogUtil.LogUtil;
    alias BasicGeographicMap = org_allbinary_media_graphics_geography_map_BasicGeographicMap.BasicGeographicMap;
    alias BasicGeographicMapUtil = org_allbinary_media_graphics_geography_map_BasicGeographicMapUtil.BasicGeographicMapUtil;
    alias GeographicMapCellPosition = org_allbinary_media_graphics_geography_map_GeographicMapCellPosition.GeographicMapCellPosition;
    alias TopViewCharacterBehavior = org_allbinary_game_behavior_topview_TopViewCharacterBehavior.TopViewCharacterBehavior;
    LogUtil logUtil;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_PlayerTopViewCharacterBehavior()
{
    this.logUtil = LogUtil.getInstance();
}

this()
{
    this.jfields_PlayerTopViewCharacterBehavior();
}
    static if (__traits(hasMember, org_allbinary_game_behavior_topview_TopViewCharacterBehavior.TopViewCharacterBehavior, "terrainEvent") && __traits(getOverloads, org_allbinary_game_behavior_topview_TopViewCharacterBehavior.TopViewCharacterBehavior, "terrainEvent").length > 0) alias terrainEvent = org_allbinary_game_behavior_topview_TopViewCharacterBehavior.TopViewCharacterBehavior.terrainEvent;
    static if (__traits(hasMember, org_allbinary_game_behavior_topview_TopViewCharacterBehavior.TopViewCharacterBehavior, "terrainMove") && __traits(getOverloads, org_allbinary_game_behavior_topview_TopViewCharacterBehavior.TopViewCharacterBehavior, "terrainMove").length > 0) alias terrainMove = org_allbinary_game_behavior_topview_TopViewCharacterBehavior.TopViewCharacterBehavior.terrainMove;
    

    override void terrainEvent(AllBinaryLayer layer, Direction direction, int x, int y, BasicGeographicMap[] geographicMapInterfaceArray, GeographicMapCellPosition geographicMapCellPosition)
    {
        TrackingEventHandler.getInstance().fireEvent(TrackingEventCircularStaticPool.getInstance().getNextInstance(layer));
    }
    

    override void terrainMove(AllBinaryLayer layer, BasicGeographicMap[] geographicMapInterfaceArray, int x, int y)
    {
        BasicGeographicMapUtil basicGeographicMapUtil = BasicGeographicMapUtil.getInstance();
        basicGeographicMapUtil.setPosition(geographicMapInterfaceArray, x, y);
    }
    

    private void moveIfOnScreen(AllBinaryLayer layer, int ax, int ay)
    {
    }
    

    private bool isTiledLayerMoveable(AllBinaryTiledLayer terrainTiledLayer, int x, int y)
    {
        return (terrainTiledLayer.getXP() + DisplayInfoSingleton.getInstance().getLastWidth() < terrainTiledLayer.getWidth() || x < 0) && (terrainTiledLayer.getXP() > 0 || x > 0);
    }
}

