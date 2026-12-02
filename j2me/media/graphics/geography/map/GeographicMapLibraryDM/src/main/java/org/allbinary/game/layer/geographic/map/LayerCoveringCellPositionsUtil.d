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
module org_allbinary_game_layer_geographic_map_LayerCoveringCellPositionsUtil;

import jall;
static import org_allbinary_util_BasicArrayList;
static import org_allbinary_layer_AllBinaryLayer;
static import org_allbinary_media_graphics_geography_map_BasicGeographicMap;
static import org_allbinary_media_graphics_geography_map_CellPositionsUtil;
static import org_allbinary_media_graphics_geography_map_GeographicMapCellPosition;

class LayerCoveringCellPositionsUtil : JObjectBase
{
    alias BasicArrayList = org_allbinary_util_BasicArrayList.BasicArrayList;
    alias AllBinaryLayer = org_allbinary_layer_AllBinaryLayer.AllBinaryLayer;
    alias BasicGeographicMap = org_allbinary_media_graphics_geography_map_BasicGeographicMap.BasicGeographicMap;
    alias CellPositionsUtil = org_allbinary_media_graphics_geography_map_CellPositionsUtil.CellPositionsUtil;
    alias GeographicMapCellPosition = org_allbinary_media_graphics_geography_map_GeographicMapCellPosition.GeographicMapCellPosition;
    private CellPositionsUtil cellPositionsUtil;
    private static __gshared LayerCoveringCellPositionsUtil jcell_instance;
    private static ref LayerCoveringCellPositionsUtil instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new LayerCoveringCellPositionsUtil();
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_LayerCoveringCellPositionsUtil()
{
    this.cellPositionsUtil = CellPositionsUtil.getInstance();
}

this()
{
    this.jfields_LayerCoveringCellPositionsUtil();
}
    

    static LayerCoveringCellPositionsUtil getInstance()
    {
        return LayerCoveringCellPositionsUtil.instance;
    }
    

    final BasicArrayList getAllXY(BasicGeographicMap geographicMapInterface, AllBinaryLayer layerInterface, int x, int y, BasicArrayList reusableList)
    {
        GeographicMapCellPosition topLeftGeographicMapCellPosition = geographicMapInterface.getCellPositionAtXY(x, y);
        return this.getAll(geographicMapInterface, topLeftGeographicMapCellPosition, layerInterface, reusableList);
    }
    

    final BasicArrayList getAll(BasicGeographicMap geographicMapInterface, GeographicMapCellPosition topLeftGeographicMapCellPosition, AllBinaryLayer layerInterface, BasicArrayList reusableList)
    {
        reusableList.clear();
        int columns = layerInterface.getWidth() / geographicMapInterface.getAllBinaryTiledLayer().getCellWidth();
        int rows = layerInterface.getHeight() / geographicMapInterface.getAllBinaryTiledLayer().getCellHeight();
        if (columns == 0) {
            columns = 1;
        }
        if (rows == 0) {
            rows = 1;
        }
        return this.cellPositionsUtil.getAll(geographicMapInterface, topLeftGeographicMapCellPosition, columns, rows, reusableList);
    }
}

