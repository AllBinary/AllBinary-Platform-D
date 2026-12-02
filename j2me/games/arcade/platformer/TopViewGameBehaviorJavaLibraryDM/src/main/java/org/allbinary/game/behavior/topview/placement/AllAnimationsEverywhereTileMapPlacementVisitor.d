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
module org_allbinary_game_behavior_topview_placement_AllAnimationsEverywhereTileMapPlacementVisitor;

import jall;
static import org_mapeditor_core_TiledMap;
static import org_allbinary_game_behavior_topview_placement_TileMapPlacementVisitor;

class AllAnimationsEverywhereTileMapPlacementVisitor : org_allbinary_game_behavior_topview_placement_TileMapPlacementVisitor.TileMapPlacementVisitor
{
    alias TiledMap = org_mapeditor_core_TiledMap.TiledMap;
    alias TileMapPlacementVisitor = org_allbinary_game_behavior_topview_placement_TileMapPlacementVisitor.TileMapPlacementVisitor;
    static if (__traits(hasMember, org_allbinary_game_behavior_topview_placement_TileMapPlacementVisitor.TileMapPlacementVisitor, "visit") && __traits(getOverloads, org_allbinary_game_behavior_topview_placement_TileMapPlacementVisitor.TileMapPlacementVisitor, "visit").length > 0) alias visit = org_allbinary_game_behavior_topview_placement_TileMapPlacementVisitor.TileMapPlacementVisitor.visit;
    

    override void visit(TiledMap lastMap, int[][] mapData)
    {
        int size = cast(int) mapData.length;
        int size2 = cast(int) mapData[0].length - 7;
        for (int index = 0; index < size; index++) {
            for (int index2 = 0; index2 < size2; index2 += 7) {
                mapData[index][index2] = 1;
                mapData[index][index2 + 1] = 17;
                mapData[index][index2 + 2] = 33;
                mapData[index][index2 + 3] = 49;
                mapData[index][index2 + 4] = 65;
                mapData[index][index2 + 5] = 81;
                mapData[index][index2 + 6] = 97;
            }
        }
    }
}

