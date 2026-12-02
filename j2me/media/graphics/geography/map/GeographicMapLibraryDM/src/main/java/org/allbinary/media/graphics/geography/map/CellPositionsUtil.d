/*
 *
 * AllBinary Open License Version 1
 * Copyright (c) 2011 AllBinary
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
module org_allbinary_media_graphics_geography_map_CellPositionsUtil;

import jall;
static import org_allbinary_util_BasicArrayList;
static import org_allbinary_game_layer_AllBinaryTiledLayer;
static import org_allbinary_util_BasicArrayListS;
static import org_allbinary_media_graphics_geography_map_BasicGeographicMapCellPositionFactory;
static import org_allbinary_media_graphics_geography_map_GeographicMapCellPosition;
static import org_allbinary_media_graphics_geography_map_BasicGeographicMap;

class CellPositionsUtil : JObjectBase
{
    alias BasicArrayList = org_allbinary_util_BasicArrayList.BasicArrayList;
    alias AllBinaryTiledLayer = org_allbinary_game_layer_AllBinaryTiledLayer.AllBinaryTiledLayer;
    alias BasicArrayListS = org_allbinary_util_BasicArrayListS.BasicArrayListS;
    alias BasicGeographicMapCellPositionFactory = org_allbinary_media_graphics_geography_map_BasicGeographicMapCellPositionFactory.BasicGeographicMapCellPositionFactory;
    alias GeographicMapCellPosition = org_allbinary_media_graphics_geography_map_GeographicMapCellPosition.GeographicMapCellPosition;
    alias BasicGeographicMap = org_allbinary_media_graphics_geography_map_BasicGeographicMap.BasicGeographicMap;
    private BasicArrayList reusableSingleThreadedSurroundingList;
    private int[][] surroundArray;
    private static __gshared CellPositionsUtil jcell_instance;
    private static ref CellPositionsUtil instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new CellPositionsUtil();
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_CellPositionsUtil()
{
    this.reusableSingleThreadedSurroundingList = new BasicArrayListS(8);
    this.surroundArray = jtyped(cast(int[][])[jtyped(cast(int[])[-1, -1]), jtyped(cast(int[])[0, -1]), jtyped(cast(int[])[1, -1]), jtyped(cast(int[])[-1, 1]), jtyped(cast(int[])[0, 1]), jtyped(cast(int[])[1, 1]), jtyped(cast(int[])[1, 0]), jtyped(cast(int[])[-1, 0])]);
}

this()
{
    this.jfields_CellPositionsUtil();
}
    

    static CellPositionsUtil getInstance()
    {
        return CellPositionsUtil.instance;
    }
    

    final BasicArrayList getAll(BasicGeographicMap geographicMapInterface, GeographicMapCellPosition topRightGeographicMapCellPosition, int columns, int rows, BasicArrayList reusableList)
    {
        reusableList.clear();
        BasicGeographicMapCellPositionFactory geographicMapCellPositionFactory = geographicMapInterface.getGeographicMapCellPositionFactory();
        int lastColumn = topRightGeographicMapCellPosition.getColumn() + columns;
        int lastRow = topRightGeographicMapCellPosition.getRow() + rows;
        if ((columns > 1 && lastColumn > geographicMapInterface.getAllBinaryTiledLayer().getColumns()) || (rows > 1 && lastRow > geographicMapInterface.getAllBinaryTiledLayer().getRows())) {
            return reusableList;
        }
        for (int rowIndex = 0; rowIndex < rows; rowIndex++) {
            for (int columnIndex = 0; columnIndex < columns; columnIndex++) {
                GeographicMapCellPosition geographicMapCellPosition = geographicMapCellPositionFactory.getAt(topRightGeographicMapCellPosition.getColumn() + columnIndex, topRightGeographicMapCellPosition.getRow() + rowIndex);
                reusableList.add(geographicMapCellPosition);
            }
        }
        return reusableList;
    }
    

    final BasicArrayList getAllSurrounding(BasicGeographicMap geographicMapInterface, BasicArrayList occupyList, BasicArrayList reusableList)
    {
        reusableList.clear();
        for (int index = occupyList.size() - 1; index >= 0; index--) {
            GeographicMapCellPosition layerGeographicMapCellPosition = jcast!(GeographicMapCellPosition)(occupyList.get(index));
            BasicArrayList surroundingGeographicMapCellPositionList = this.getAllSurroundingAt(geographicMapInterface, layerGeographicMapCellPosition, this.reusableSingleThreadedSurroundingList);
            for (int index2 = surroundingGeographicMapCellPositionList.size() - 1; index2 >= 0; index2--) {
                GeographicMapCellPosition geographicMapCellPosition = jcast!(GeographicMapCellPosition)(surroundingGeographicMapCellPositionList.get(index2));
                if (!reusableList.contains(geographicMapCellPosition) && !occupyList.contains(geographicMapCellPosition)) {
                    reusableList.add(geographicMapCellPosition);
                }
            }
        }
        return reusableList;
    }
    

    final BasicArrayList getAllSurroundingAt(BasicGeographicMap geographicMapInterface, GeographicMapCellPosition layerGeographicMapCellPosition, BasicArrayList reusableSurroundingList)
    {
        reusableSurroundingList.clear();
        BasicGeographicMapCellPositionFactory geographicMapCellPositionFactory = geographicMapInterface.getGeographicMapCellPositionFactory();
        AllBinaryTiledLayer tiledLayer = geographicMapInterface.getAllBinaryTiledLayer();
        int row;
        int column;
        for (int index = 0; index < 8; index++) {
            column = layerGeographicMapCellPosition.getColumn() + this.surroundArray[index][0];
            row = layerGeographicMapCellPosition.getRow() + this.surroundArray[index][1];
            if (tiledLayer.isOnTileLayer(column, row)) {
                GeographicMapCellPosition geographicMapCellPosition = geographicMapCellPositionFactory.getAt(column, row);
                reusableSurroundingList.add(geographicMapCellPosition);
            }
        }
        return reusableSurroundingList;
    }
}

