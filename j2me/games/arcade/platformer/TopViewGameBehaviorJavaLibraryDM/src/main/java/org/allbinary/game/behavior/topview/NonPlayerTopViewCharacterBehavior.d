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
module org_allbinary_game_behavior_topview_NonPlayerTopViewCharacterBehavior;

import jall;
static import org_allbinary_media_graphics_geography_map_MultiGeographicMapBehavior;
static import org_allbinary_direction_Direction;
static import org_allbinary_direction_DirectionFactory;
static import org_allbinary_game_terrain_BasicTerrainInfo;
static import org_allbinary_game_terrain_TerrainEvent;
static import org_allbinary_game_terrain_TerrainEventCircularStaticPool;
static import org_allbinary_game_terrain_TerrainEventHandler;
static import org_allbinary_layer_AllBinaryLayer;
static import org_allbinary_math_AngleFactory;
static import org_allbinary_media_graphics_geography_map_BasicGeographicMap;
static import org_allbinary_media_graphics_geography_map_BasicGeographicMapCellPositionFactory;
static import org_allbinary_media_graphics_geography_map_GeographicMapCellPosition;
static import org_allbinary_media_graphics_geography_map_GeographicMapCellType;
static import org_allbinary_media_graphics_geography_map_SimpleGeographicMapCellPositionFactory;
static import org_allbinary_game_behavior_topview_TopViewCharacterBehavior;

class NonPlayerTopViewCharacterBehavior : org_allbinary_game_behavior_topview_TopViewCharacterBehavior.TopViewCharacterBehavior
{
    alias MultiGeographicMapBehavior = org_allbinary_media_graphics_geography_map_MultiGeographicMapBehavior.MultiGeographicMapBehavior;
    alias Direction = org_allbinary_direction_Direction.Direction;
    alias DirectionFactory = org_allbinary_direction_DirectionFactory.DirectionFactory;
    alias BasicTerrainInfo = org_allbinary_game_terrain_BasicTerrainInfo.BasicTerrainInfo;
    alias TerrainEvent = org_allbinary_game_terrain_TerrainEvent.TerrainEvent;
    alias TerrainEventCircularStaticPool = org_allbinary_game_terrain_TerrainEventCircularStaticPool.TerrainEventCircularStaticPool;
    alias TerrainEventHandler = org_allbinary_game_terrain_TerrainEventHandler.TerrainEventHandler;
    alias AllBinaryLayer = org_allbinary_layer_AllBinaryLayer.AllBinaryLayer;
    alias AngleFactory = org_allbinary_math_AngleFactory.AngleFactory;
    alias BasicGeographicMap = org_allbinary_media_graphics_geography_map_BasicGeographicMap.BasicGeographicMap;
    alias BasicGeographicMapCellPositionFactory = org_allbinary_media_graphics_geography_map_BasicGeographicMapCellPositionFactory.BasicGeographicMapCellPositionFactory;
    alias GeographicMapCellPosition = org_allbinary_media_graphics_geography_map_GeographicMapCellPosition.GeographicMapCellPosition;
    alias GeographicMapCellType = org_allbinary_media_graphics_geography_map_GeographicMapCellType.GeographicMapCellType;
    alias SimpleGeographicMapCellPositionFactory = org_allbinary_media_graphics_geography_map_SimpleGeographicMapCellPositionFactory.SimpleGeographicMapCellPositionFactory;
    alias TopViewCharacterBehavior = org_allbinary_game_behavior_topview_TopViewCharacterBehavior.TopViewCharacterBehavior;
    private MultiGeographicMapBehavior geographicMapBehavior;
    private BasicTerrainInfo CLIFF;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_NonPlayerTopViewCharacterBehavior()
{
    this.geographicMapBehavior = new MultiGeographicMapBehavior();
    this.CLIFF = new BasicTerrainInfo(AngleFactory.getInstance().DOWN);
}

this()
{
    this.jfields_NonPlayerTopViewCharacterBehavior();
}
    static if (__traits(hasMember, org_allbinary_game_behavior_topview_TopViewCharacterBehavior.TopViewCharacterBehavior, "terrainEvent") && __traits(getOverloads, org_allbinary_game_behavior_topview_TopViewCharacterBehavior.TopViewCharacterBehavior, "terrainEvent").length > 0) alias terrainEvent = org_allbinary_game_behavior_topview_TopViewCharacterBehavior.TopViewCharacterBehavior.terrainEvent;
    static if (__traits(hasMember, org_allbinary_game_behavior_topview_TopViewCharacterBehavior.TopViewCharacterBehavior, "terrainMove") && __traits(getOverloads, org_allbinary_game_behavior_topview_TopViewCharacterBehavior.TopViewCharacterBehavior, "terrainMove").length > 0) alias terrainMove = org_allbinary_game_behavior_topview_TopViewCharacterBehavior.TopViewCharacterBehavior.terrainMove;
    

    void terrainEvent(AllBinaryLayer layer, Direction direction, int x, int y, BasicGeographicMap[] geographicMapInterfaceArray, GeographicMapCellType[] geographicMapCellTypeArray, GeographicMapCellPosition geographicMapCellPosition)
    {
        int maxColumns = geographicMapInterfaceArray[0].getAllBinaryTiledLayer().getColumns();
        if (geographicMapCellPosition.getColumn() > 0 && geographicMapCellPosition.getColumn() < maxColumns) {
            GeographicMapCellPosition nextTerrainGeographicMapCellPosition = SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION;
            BasicGeographicMapCellPositionFactory geographicMapCellPositionFactory = geographicMapInterfaceArray[0].getGeographicMapCellPositionFactory();
            if (direction is DirectionFactory.getInstance().LEFT) {
                nextTerrainGeographicMapCellPosition = geographicMapCellPositionFactory.getAt(geographicMapCellPosition.getColumn() - 1, geographicMapCellPosition.getRow());
            } else if (direction is DirectionFactory.getInstance().RIGHT) {
                nextTerrainGeographicMapCellPosition = geographicMapCellPositionFactory.getAt(geographicMapCellPosition.getColumn() + 1, geographicMapCellPosition.getRow());
            }
            this.geographicMapBehavior.getCellTypeAt(geographicMapInterfaceArray, geographicMapCellTypeArray, nextTerrainGeographicMapCellPosition);
            bool hasSolidBlock = this.hasSolidBlock(geographicMapInterfaceArray, geographicMapCellTypeArray);
            if (!hasSolidBlock) {
                TerrainEvent terrainEvent = TerrainEventCircularStaticPool.getInstance().getNext(this.CLIFF);
                TerrainEventHandler.getInstance(layer).fireEvent(terrainEvent);
            }
        }
    }
    

    override void terrainMove(AllBinaryLayer layer, BasicGeographicMap[] geographicMapInterfaceArray, int x, int y)
    {
        layer.moveDXY(x, y);
    }
}

