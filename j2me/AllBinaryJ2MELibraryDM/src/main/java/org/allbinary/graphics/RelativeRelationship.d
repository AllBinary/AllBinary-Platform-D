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
module org_allbinary_graphics_RelativeRelationship;

import jall;
static import org_allbinary_util_BasicArrayList;
static import org_allbinary_util_BasicArrayListUtil;
static import org_allbinary_graphics_PointFactory;
static import org_allbinary_graphics_GPoint;

class RelativeRelationship : JObjectBase
{
    alias BasicArrayList = org_allbinary_util_BasicArrayList.BasicArrayList;
    alias BasicArrayListUtil = org_allbinary_util_BasicArrayListUtil.BasicArrayListUtil;
    alias PointFactory = org_allbinary_graphics_PointFactory.PointFactory;
    alias GPoint = org_allbinary_graphics_GPoint.GPoint;
    private BasicArrayList typesAllowedList;
    private int x;
    private int y;
    private int z;
    private static __gshared RelativeRelationship jcell_NULL_RELATIVE_RELATIONSHIP;
    static ref RelativeRelationship NULL_RELATIVE_RELATIONSHIP() { jclinit(); return jcell_NULL_RELATIVE_RELATIONSHIP; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_NULL_RELATIVE_RELATIONSHIP = new RelativeRelationship(PointFactory.getInstance().ZERO_ZERO, BasicArrayListUtil.getInstance().getImmutableInstance());
}
    

    this(GPoint point, BasicArrayList typesAllowedList)
    {
        this.x = point.getX();
        this.y = point.getY();
        this.z = point.getZ();
        this.typesAllowedList = typesAllowedList;
    }
    

    int getX()
    {
        return this.x;
    }
    

    int getY()
    {
        return this.y;
    }
    

    int getZ()
    {
        return this.z;
    }
    

    BasicArrayList getTypesAllowedList()
    {
        return this.typesAllowedList;
    }
    

    void setTypesAllowedList(BasicArrayList typesAllowedList)
    {
        this.typesAllowedList = typesAllowedList;
    }
}

