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
module org_allbinary_game_behavior_topview_placement_PropsTileMapPlacementVisitor;

import jall;
static import org_allbinary_game_rand_MyRandomFactory;
static import org_allbinary_logic_communication_log_LogUtil;
static import org_allbinary_string_CommonStrings;
static import org_mapeditor_core_TileLayer;
static import org_mapeditor_core_TiledMap;
static import org_allbinary_game_behavior_topview_placement_TileMapPlacementVisitor;

class PropsTileMapPlacementVisitor : org_allbinary_game_behavior_topview_placement_TileMapPlacementVisitor.TileMapPlacementVisitor
{
    alias MyRandomFactory = org_allbinary_game_rand_MyRandomFactory.MyRandomFactory;
    alias LogUtil = org_allbinary_logic_communication_log_LogUtil.LogUtil;
    alias CommonStrings = org_allbinary_string_CommonStrings.CommonStrings;
    alias TileLayer = org_mapeditor_core_TileLayer.TileLayer;
    alias TiledMap = org_mapeditor_core_TiledMap.TiledMap;
    alias TileMapPlacementVisitor = org_allbinary_game_behavior_topview_placement_TileMapPlacementVisitor.TileMapPlacementVisitor;
    LogUtil logUtil;
    private MyRandomFactory randomFactory;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_PropsTileMapPlacementVisitor()
{
    this.logUtil = LogUtil.getInstance();
    this.randomFactory = MyRandomFactory.getInstance();
}

this()
{
    this.jfields_PropsTileMapPlacementVisitor();
}
    static if (__traits(hasMember, org_allbinary_game_behavior_topview_placement_TileMapPlacementVisitor.TileMapPlacementVisitor, "visit") && __traits(getOverloads, org_allbinary_game_behavior_topview_placement_TileMapPlacementVisitor.TileMapPlacementVisitor, "visit").length > 0) alias visit = org_allbinary_game_behavior_topview_placement_TileMapPlacementVisitor.TileMapPlacementVisitor.visit;
    

    override void visit(TiledMap lastMap, int[][] mapData)
    {
        int layerIndex = 0;
        TileLayer tileLayer = (jcast!(TileLayer)(lastMap.getLayer(layerIndex)));
        int[][] mapArray = tileLayer.getMapArray();
        int size = cast(int) mapData.length;
        int size2 = cast(int) mapData[0].length;
        for (int index = 0; index < size; index++) {
            for (int index2 = 0; index2 < size2; index2++) {
                if (mapArray[index][index2] == 14) {
                } else {
                    this.visit2(mapArray, mapData, index, index2);
                }
                if (index % 7 == 0) {
                    if (mapArray[index][index2] == 19) {
                        int randomInt = this.randomFactory.getAbsoluteNextIntAllowZero(3);
                        if (randomInt == 0) {
                            mapData[index][index2] = 1;
                        } else if (randomInt == 1) {
                            mapData[index][index2] = 81;
                        } else if (randomInt == 2) {
                            mapData[index][index2] = 97;
                        }
                    } else if (mapArray[index][index2] == 17) {
                        int randomInt = this.randomFactory.getAbsoluteNextIntAllowZero(3);
                        if (randomInt == 0) {
                            mapData[index][index2] = 17;
                        } else if (randomInt == 1) {
                            mapData[index][index2] = 81;
                        } else if (randomInt == 2) {
                            mapData[index][index2] = 97;
                        }
                    }
                }
                if (index2 % 7 == 0) {
                    if (mapArray[index][index2] == 34) {
                        int randomInt = this.randomFactory.getAbsoluteNextIntAllowZero(4);
                        if (randomInt == 0) {
                            mapData[index][index2] = 33;
                        } else if (randomInt == 1) {
                            mapData[index][index2] = 65;
                        } else if (randomInt == 2) {
                            mapData[index][index2] = 81;
                        } else if (randomInt == 3) {
                            mapData[index][index2] = 97;
                        }
                    }
                }
            }
        }
    }
    

    void visit2(int[][] mapArray, int[][] mapData, int index, int index2)
    {
        CommonStrings commonStrings = CommonStrings.getInstance();
        int countX = 0;
        int countY = 0;
        int index3 = index - 1;
        for (int index4 = index2 - 1; index4 > 0; index4--) {
            index3--;
            if (index3 < 0 || index4 < 0) {
                return;
            }
            if (mapArray[index3][index4] != 14 || mapData[index3][index4] != 0) {
                if (countX > 10 && countY > 10) {
                    for (int index5 = index3 + 1; index5 < index - 1; index5++) {
                        for (int index6 = index4 + 1; index6 < index2 - 1; index6++) {
                            if (mapArray[index5][index6] != 14 || mapData[index5][index6] != 0) {
                                return;
                            }
                        }
                    }
                    int x = index - (countX / 2);
                    int y = index2 - (countY / 2);
                    if (x >= 0 && y >= 0 && x < cast(int) mapData.length && y < cast(int) mapData[0].length) {
                    }
                }
                return;
            }
            countY++;
            countX++;
        }
    }
}

