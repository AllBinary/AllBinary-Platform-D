/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2003 AllBinary 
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
module org_allbinary_game_layer_GeographicMapCellPositionArea;

import jall;
static import org_allbinary_util_BasicArrayList;
static import org_allbinary_util_CircularIndexUtil;
static import org_allbinary_game_layer_geographic_map_LayerCoveringCellPositionsUtil;
static import org_allbinary_layer_AllBinaryLayer;
static import org_allbinary_media_graphics_geography_map_BasicGeographicMap;
static import org_allbinary_media_graphics_geography_map_CellPositionsUtil;
static import org_allbinary_media_graphics_geography_map_GeographicMapCellPosition;
static import org_allbinary_util_BasicArrayListS;
static import org_allbinary_util_BasicArrayListUtil;
static import org_allbinary_game_layer_GeographicMapCellPositionAreaBase;

class GeographicMapCellPositionArea : org_allbinary_game_layer_GeographicMapCellPositionAreaBase.GeographicMapCellPositionAreaBase
{
    alias BasicArrayList = org_allbinary_util_BasicArrayList.BasicArrayList;
    alias CircularIndexUtil = org_allbinary_util_CircularIndexUtil.CircularIndexUtil;
    alias LayerCoveringCellPositionsUtil = org_allbinary_game_layer_geographic_map_LayerCoveringCellPositionsUtil.LayerCoveringCellPositionsUtil;
    alias AllBinaryLayer = org_allbinary_layer_AllBinaryLayer.AllBinaryLayer;
    alias BasicGeographicMap = org_allbinary_media_graphics_geography_map_BasicGeographicMap.BasicGeographicMap;
    alias CellPositionsUtil = org_allbinary_media_graphics_geography_map_CellPositionsUtil.CellPositionsUtil;
    alias GeographicMapCellPosition = org_allbinary_media_graphics_geography_map_GeographicMapCellPosition.GeographicMapCellPosition;
    alias BasicArrayListS = org_allbinary_util_BasicArrayListS.BasicArrayListS;
    alias BasicArrayListUtil = org_allbinary_util_BasicArrayListUtil.BasicArrayListUtil;
    alias GeographicMapCellPositionAreaBase = org_allbinary_game_layer_GeographicMapCellPositionAreaBase.GeographicMapCellPositionAreaBase;
    private CellPositionsUtil cellPositionsUtil;
    private LayerCoveringCellPositionsUtil layerCoveringCellPositionsUtil;
    private BasicArrayList reusableOccupyingGeographicMapCellPositionList;
    private BasicArrayList reusableSurroundingGeographicMapCellPositionList;
    private CircularIndexUtil surroundingCircularIndexUtil;
    private AllBinaryLayer layerInterface;
    private BasicArrayList LIST;
    private BasicArrayList occupyingGeographicMapCellPositionList;
    private BasicArrayList surroundingGeographicMapCellPositionList;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_GeographicMapCellPositionArea()
{
    this.cellPositionsUtil = CellPositionsUtil.getInstance();
    this.layerCoveringCellPositionsUtil = LayerCoveringCellPositionsUtil.getInstance();
    this.reusableOccupyingGeographicMapCellPositionList = new BasicArrayListS(4);
    this.reusableSurroundingGeographicMapCellPositionList = new BasicArrayListS(12);
    this.surroundingCircularIndexUtil = CircularIndexUtil.createInstance(0);
    this.LIST = BasicArrayListUtil.getInstance().getImmutableInstance();
    this.occupyingGeographicMapCellPositionList = this.LIST;
    this.surroundingGeographicMapCellPositionList = this.LIST;
}
    static if (__traits(hasMember, org_allbinary_game_layer_GeographicMapCellPositionAreaBase.GeographicMapCellPositionAreaBase, "update") && __traits(getOverloads, org_allbinary_game_layer_GeographicMapCellPositionAreaBase.GeographicMapCellPositionAreaBase, "update").length > 0) alias update = org_allbinary_game_layer_GeographicMapCellPositionAreaBase.GeographicMapCellPositionAreaBase.update;
    static if (__traits(hasMember, org_allbinary_game_layer_GeographicMapCellPositionAreaBase.GeographicMapCellPositionAreaBase, "getOccupyingGeographicMapCellPositionList") && __traits(getOverloads, org_allbinary_game_layer_GeographicMapCellPositionAreaBase.GeographicMapCellPositionAreaBase, "getOccupyingGeographicMapCellPositionList").length > 0) alias getOccupyingGeographicMapCellPositionList = org_allbinary_game_layer_GeographicMapCellPositionAreaBase.GeographicMapCellPositionAreaBase.getOccupyingGeographicMapCellPositionList;
    static if (__traits(hasMember, org_allbinary_game_layer_GeographicMapCellPositionAreaBase.GeographicMapCellPositionAreaBase, "getSurroundingGeographicMapCellPositionList") && __traits(getOverloads, org_allbinary_game_layer_GeographicMapCellPositionAreaBase.GeographicMapCellPositionAreaBase, "getSurroundingGeographicMapCellPositionList").length > 0) alias getSurroundingGeographicMapCellPositionList = org_allbinary_game_layer_GeographicMapCellPositionAreaBase.GeographicMapCellPositionAreaBase.getSurroundingGeographicMapCellPositionList;
    static if (__traits(hasMember, org_allbinary_game_layer_GeographicMapCellPositionAreaBase.GeographicMapCellPositionAreaBase, "getNextSurroundingGeographicMapCellPosition") && __traits(getOverloads, org_allbinary_game_layer_GeographicMapCellPositionAreaBase.GeographicMapCellPositionAreaBase, "getNextSurroundingGeographicMapCellPosition").length > 0) alias getNextSurroundingGeographicMapCellPosition = org_allbinary_game_layer_GeographicMapCellPositionAreaBase.GeographicMapCellPositionAreaBase.getNextSurroundingGeographicMapCellPosition;
    

    this(AllBinaryLayer layerInterface)
    {
        this.jfields_GeographicMapCellPositionArea();
        this.layerInterface = layerInterface;
    }
    

    override void update(BasicGeographicMap geographicMapInterface)
    {
        this.occupyingGeographicMapCellPositionList = this.layerCoveringCellPositionsUtil.getAllXY(geographicMapInterface, this.layerInterface, this.layerInterface.getXP(), this.layerInterface.getYP(), this.reusableOccupyingGeographicMapCellPositionList);
        this.surroundingGeographicMapCellPositionList = this.cellPositionsUtil.getAllSurrounding(geographicMapInterface, this.occupyingGeographicMapCellPositionList, this.reusableSurroundingGeographicMapCellPositionList);
        this.surroundingCircularIndexUtil.setSize(this.surroundingGeographicMapCellPositionList.size());
    }
    

    override BasicArrayList getOccupyingGeographicMapCellPositionList()
    {
        return this.occupyingGeographicMapCellPositionList;
    }
    

    override BasicArrayList getSurroundingGeographicMapCellPositionList()
    {
        return this.surroundingGeographicMapCellPositionList;
    }
    

    override GeographicMapCellPosition getNextSurroundingGeographicMapCellPosition()
    {
        GeographicMapCellPosition geographicMapCellPosition = jcast!(GeographicMapCellPosition)(this.surroundingGeographicMapCellPositionList.get(this.surroundingCircularIndexUtil.getIndex()));
        this.surroundingCircularIndexUtil.next();
        return geographicMapCellPosition;
    }
}

