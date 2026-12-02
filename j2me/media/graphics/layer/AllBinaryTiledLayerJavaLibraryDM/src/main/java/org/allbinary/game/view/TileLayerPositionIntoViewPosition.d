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
module org_allbinary_game_view_TileLayerPositionIntoViewPosition;

import jall;
static import org_allbinary_game_layer_AllBinaryTiledLayer;
static import org_allbinary_layer_Layer;
static import org_allbinary_layer_NullLayer;
static import org_allbinary_view_ViewPosition;

class TileLayerPositionIntoViewPosition : org_allbinary_view_ViewPosition.ViewPosition
{
    alias AllBinaryTiledLayer = org_allbinary_game_layer_AllBinaryTiledLayer.AllBinaryTiledLayer;
    alias Layer = org_allbinary_layer_Layer.Layer;
    alias NullLayer = org_allbinary_layer_NullLayer.NullLayer;
    alias ViewPosition = org_allbinary_view_ViewPosition.ViewPosition;
    private Layer tiledLayer;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_TileLayerPositionIntoViewPosition()
{
    this.tiledLayer = NullLayer.getInstance();
}
    static if (__traits(hasMember, org_allbinary_view_ViewPosition.ViewPosition, "getX") && __traits(getOverloads, org_allbinary_view_ViewPosition.ViewPosition, "getX").length > 0) alias getX = org_allbinary_view_ViewPosition.ViewPosition.getX;
    static if (__traits(hasMember, org_allbinary_view_ViewPosition.ViewPosition, "getY") && __traits(getOverloads, org_allbinary_view_ViewPosition.ViewPosition, "getY").length > 0) alias getY = org_allbinary_view_ViewPosition.ViewPosition.getY;
    static if (__traits(hasMember, org_allbinary_view_ViewPosition.ViewPosition, "getZ") && __traits(getOverloads, org_allbinary_view_ViewPosition.ViewPosition, "getZ").length > 0) alias getZ = org_allbinary_view_ViewPosition.ViewPosition.getZ;
    

    this()
    {
        super(0, 0, 0);
        this.jfields_TileLayerPositionIntoViewPosition();
    }
    

    override int getX()
    {
        return super.getX() - this.tiledLayer.getXP();
    }
    

    override int getY()
    {
        return super.getY() - this.tiledLayer.getYP();
    }
    

    override int getZ()
    {
        return super.getZ() - this.tiledLayer.getZP();
    }
    

    void setTiledLayer(AllBinaryTiledLayer tiledLayer)
    {
        this.tiledLayer = tiledLayer;
    }
}

