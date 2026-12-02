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
module org_allbinary_layer_relationship_RelativeLayerRelationship;

import jall;
static import org_allbinary_graphics_GPoint;
static import org_allbinary_graphics_RelativeRelationship;
static import org_allbinary_layer_AllBinaryLayer;
static import org_allbinary_util_BasicArrayList;

class RelativeLayerRelationship : org_allbinary_graphics_RelativeRelationship.RelativeRelationship
{
    alias GPoint = org_allbinary_graphics_GPoint.GPoint;
    alias RelativeRelationship = org_allbinary_graphics_RelativeRelationship.RelativeRelationship;
    alias AllBinaryLayer = org_allbinary_layer_AllBinaryLayer.AllBinaryLayer;
    alias BasicArrayList = org_allbinary_util_BasicArrayList.BasicArrayList;
    private AllBinaryLayer layer;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_RelativeLayerRelationship()
{
    this.layer = AllBinaryLayer.NULL_ALLBINARY_LAYER;
}
    static if (__traits(hasMember, org_allbinary_graphics_RelativeRelationship.RelativeRelationship, "getX") && __traits(getOverloads, org_allbinary_graphics_RelativeRelationship.RelativeRelationship, "getX").length > 0) alias getX = org_allbinary_graphics_RelativeRelationship.RelativeRelationship.getX;
    static if (__traits(hasMember, org_allbinary_graphics_RelativeRelationship.RelativeRelationship, "getY") && __traits(getOverloads, org_allbinary_graphics_RelativeRelationship.RelativeRelationship, "getY").length > 0) alias getY = org_allbinary_graphics_RelativeRelationship.RelativeRelationship.getY;
    static if (__traits(hasMember, org_allbinary_graphics_RelativeRelationship.RelativeRelationship, "getZ") && __traits(getOverloads, org_allbinary_graphics_RelativeRelationship.RelativeRelationship, "getZ").length > 0) alias getZ = org_allbinary_graphics_RelativeRelationship.RelativeRelationship.getZ;
    

    this(AllBinaryLayer layer, GPoint point, BasicArrayList typesAllowedList)
    {
        super(point, typesAllowedList);
        this.jfields_RelativeLayerRelationship();
        this.layer = layer;
    }
    

    override int getX()
    {
        return this.layer.getXP() + super.getX();
    }
    

    override int getY()
    {
        return this.layer.getYP() + super.getY();
    }
    

    override int getZ()
    {
        return this.layer.getZP() + super.getZ();
    }
}

