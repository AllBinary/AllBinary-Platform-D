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
module org_allbinary_game_view_StaticTileLayerIntoPositionViewPosition;

import jall;
static import org_allbinary_game_layer_AllBinaryTiledLayer;
static import org_allbinary_layer_AllBinaryLayer;
static import org_allbinary_layer_Layer;
static import org_allbinary_layer_NullLayer;
static import org_allbinary_view_ViewPosition;

class StaticTileLayerIntoPositionViewPosition : org_allbinary_view_ViewPosition.ViewPosition
{
    alias AllBinaryTiledLayer = org_allbinary_game_layer_AllBinaryTiledLayer.AllBinaryTiledLayer;
    alias AllBinaryLayer = org_allbinary_layer_AllBinaryLayer.AllBinaryLayer;
    alias Layer = org_allbinary_layer_Layer.Layer;
    alias NullLayer = org_allbinary_layer_NullLayer.NullLayer;
    alias ViewPosition = org_allbinary_view_ViewPosition.ViewPosition;
    private static __gshared Layer jcell_tiledLayer;
    private static ref Layer tiledLayer() { jclinit(); return jcell_tiledLayer; }
    private static __gshared AllBinaryLayer jcell_layer;
    static ref AllBinaryLayer layer() { jclinit(); return jcell_layer; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_tiledLayer = NullLayer.getInstance();
    jcell_layer = AllBinaryLayer.NULL_ALLBINARY_LAYER;
}
    static if (__traits(hasMember, org_allbinary_view_ViewPosition.ViewPosition, "getX") && __traits(getOverloads, org_allbinary_view_ViewPosition.ViewPosition, "getX").length > 0) alias getX = org_allbinary_view_ViewPosition.ViewPosition.getX;
    static if (__traits(hasMember, org_allbinary_view_ViewPosition.ViewPosition, "getY") && __traits(getOverloads, org_allbinary_view_ViewPosition.ViewPosition, "getY").length > 0) alias getY = org_allbinary_view_ViewPosition.ViewPosition.getY;
    static if (__traits(hasMember, org_allbinary_view_ViewPosition.ViewPosition, "getZ") && __traits(getOverloads, org_allbinary_view_ViewPosition.ViewPosition, "getZ").length > 0) alias getZ = org_allbinary_view_ViewPosition.ViewPosition.getZ;
    

    this()
    {
        super(0, 0, 0);
    }
    

    override int getX()
    {
        return super.getX() - StaticTileLayerIntoPositionViewPosition.tiledLayer.getXP();
    }
    

    override int getY()
    {
        return super.getY() - StaticTileLayerIntoPositionViewPosition.tiledLayer.getYP();
    }
    

    override int getZ()
    {
        return super.getZ() - StaticTileLayerIntoPositionViewPosition.tiledLayer.getZP();
    }
    

    static void setTiledLayer(AllBinaryTiledLayer tiledLayer)
    {
        StaticTileLayerIntoPositionViewPosition.tiledLayer = tiledLayer;
    }
}

