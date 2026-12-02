/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2025 AllBinary 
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
module org_allbinary_view_ViewPosition;

import jall;
static import org_allbinary_layer_AllBinaryLayer;
static import org_allbinary_view_ViewPositionBase;

class ViewPosition : org_allbinary_view_ViewPositionBase.ViewPositionBase
{
    alias AllBinaryLayer = org_allbinary_layer_AllBinaryLayer.AllBinaryLayer;
    alias ViewPositionBase = org_allbinary_view_ViewPositionBase.ViewPositionBase;
    private AllBinaryLayer allbinaryLayer;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_ViewPosition()
{
    this.allbinaryLayer = AllBinaryLayer.NULL_ALLBINARY_LAYER;
}
    static if (__traits(hasMember, org_allbinary_view_ViewPositionBase.ViewPositionBase, "getX") && __traits(getOverloads, org_allbinary_view_ViewPositionBase.ViewPositionBase, "getX").length > 0) alias getX = org_allbinary_view_ViewPositionBase.ViewPositionBase.getX;
    static if (__traits(hasMember, org_allbinary_view_ViewPositionBase.ViewPositionBase, "getY") && __traits(getOverloads, org_allbinary_view_ViewPositionBase.ViewPositionBase, "getY").length > 0) alias getY = org_allbinary_view_ViewPositionBase.ViewPositionBase.getY;
    static if (__traits(hasMember, org_allbinary_view_ViewPositionBase.ViewPositionBase, "getZ") && __traits(getOverloads, org_allbinary_view_ViewPositionBase.ViewPositionBase, "getZ").length > 0) alias getZ = org_allbinary_view_ViewPositionBase.ViewPositionBase.getZ;
    static if (__traits(hasMember, org_allbinary_view_ViewPositionBase.ViewPositionBase, "getX2") && __traits(getOverloads, org_allbinary_view_ViewPositionBase.ViewPositionBase, "getX2").length > 0) alias getX2 = org_allbinary_view_ViewPositionBase.ViewPositionBase.getX2;
    static if (__traits(hasMember, org_allbinary_view_ViewPositionBase.ViewPositionBase, "getY2") && __traits(getOverloads, org_allbinary_view_ViewPositionBase.ViewPositionBase, "getY2").length > 0) alias getY2 = org_allbinary_view_ViewPositionBase.ViewPositionBase.getY2;
    static if (__traits(hasMember, org_allbinary_view_ViewPositionBase.ViewPositionBase, "getZ2") && __traits(getOverloads, org_allbinary_view_ViewPositionBase.ViewPositionBase, "getZ2").length > 0) alias getZ2 = org_allbinary_view_ViewPositionBase.ViewPositionBase.getZ2;
    static if (__traits(hasMember, org_allbinary_view_ViewPositionBase.ViewPositionBase, "setAllbinaryLayer") && __traits(getOverloads, org_allbinary_view_ViewPositionBase.ViewPositionBase, "setAllbinaryLayer").length > 0) alias setAllbinaryLayer = org_allbinary_view_ViewPositionBase.ViewPositionBase.setAllbinaryLayer;
    

    static ViewPosition getInstanceD()
    {
        return new ViewPosition(0, 0, 0);
    }
    

    this(int x, int y, int z)
    {
        super(x, y, z);
        this.jfields_ViewPosition();
    }
    

    override int getX()
    {
        return this.allbinaryLayer.getXP();
    }
    

    override int getY()
    {
        return this.allbinaryLayer.getYP();
    }
    

    override int getZ()
    {
        return this.allbinaryLayer.getZP();
    }
    

    override int getX2()
    {
        return this.getX() + this.allbinaryLayer.getWidth();
    }
    

    override int getY2()
    {
        return this.getY() + this.allbinaryLayer.getHeight();
    }
    

    override int getZ2()
    {
        return cast(int) ((cast(long) (this.getZ()) + this.allbinaryLayer.getDepth()));
    }
    

    override void setAllbinaryLayer(JObject allbinaryLayer)
    {
        this.allbinaryLayer = jcast!(AllBinaryLayer)(allbinaryLayer);
    }
}

