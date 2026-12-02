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
module org_allbinary_graphics_CustomGPoint;

import jall;
static import org_allbinary_graphics_GPoint;

class CustomGPoint : org_allbinary_graphics_GPoint.GPoint
{
    alias GPoint = org_allbinary_graphics_GPoint.GPoint;
    private int cx;
    private int cy;
    private int cz;
    private static __gshared CustomGPoint jcell_NULL_CUSTOM_POINT;
    static ref CustomGPoint NULL_CUSTOM_POINT() { jclinit(); return jcell_NULL_CUSTOM_POINT; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_NULL_CUSTOM_POINT = new CustomGPoint(0, 0, 0);
}
    static if (__traits(hasMember, org_allbinary_graphics_GPoint.GPoint, "getInstance") && __traits(getOverloads, org_allbinary_graphics_GPoint.GPoint, "getInstance").length > 0) alias getInstance = org_allbinary_graphics_GPoint.GPoint.getInstance;
    static if (__traits(hasMember, org_allbinary_graphics_GPoint.GPoint, "getX") && __traits(getOverloads, org_allbinary_graphics_GPoint.GPoint, "getX").length > 0) alias getX = org_allbinary_graphics_GPoint.GPoint.getX;
    static if (__traits(hasMember, org_allbinary_graphics_GPoint.GPoint, "getY") && __traits(getOverloads, org_allbinary_graphics_GPoint.GPoint, "getY").length > 0) alias getY = org_allbinary_graphics_GPoint.GPoint.getY;
    static if (__traits(hasMember, org_allbinary_graphics_GPoint.GPoint, "getZ") && __traits(getOverloads, org_allbinary_graphics_GPoint.GPoint, "getZ").length > 0) alias getZ = org_allbinary_graphics_GPoint.GPoint.getZ;
    

    static CustomGPoint getInstance(GPoint point)
    {
        return new CustomGPoint(point.getX(), point.getY(), point.getZ());
    }
    

    static CustomGPoint getInstance3(int x, int y)
    {
        return new CustomGPoint(x, y, 3);
    }
    

    this(int x, int y, int z)
    {
        super(x, y, z);
    }
    

    void setX(int x)
    {
        this.cx = x;
    }
    

    override int getX()
    {
        return this.cx;
    }
    

    void setY(int y)
    {
        this.cy = y;
    }
    

    override int getY()
    {
        return this.cy;
    }
    

    void setZ(int z)
    {
        this.cz = z;
    }
    

    override int getZ()
    {
        return this.cz;
    }
}

