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
module org_allbinary_view_StaticViewPosition;

import jall;
static import org_allbinary_view_ViewPosition;

class StaticViewPosition : org_allbinary_view_ViewPosition.ViewPosition
{
    alias ViewPosition = org_allbinary_view_ViewPosition.ViewPosition;
    static if (__traits(hasMember, org_allbinary_view_ViewPosition.ViewPosition, "getX") && __traits(getOverloads, org_allbinary_view_ViewPosition.ViewPosition, "getX").length > 0) alias getX = org_allbinary_view_ViewPosition.ViewPosition.getX;
    static if (__traits(hasMember, org_allbinary_view_ViewPosition.ViewPosition, "getY") && __traits(getOverloads, org_allbinary_view_ViewPosition.ViewPosition, "getY").length > 0) alias getY = org_allbinary_view_ViewPosition.ViewPosition.getY;
    static if (__traits(hasMember, org_allbinary_view_ViewPosition.ViewPosition, "getZ") && __traits(getOverloads, org_allbinary_view_ViewPosition.ViewPosition, "getZ").length > 0) alias getZ = org_allbinary_view_ViewPosition.ViewPosition.getZ;
    

    this(int x, int y, int z)
    {
        super(x, y, z);
    }
    

    override int getX()
    {
        return this.getRawX();
    }
    

    override int getY()
    {
        return this.getRawY();
    }
    

    override int getZ()
    {
        return this.getRawZ();
    }
}

