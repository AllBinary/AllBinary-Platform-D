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
module org_allbinary_media_graphics_geography_map_GeographicMapCellType;

import jall;
static import org_allbinary_logic_communication_log_LogUtil;
static import org_allbinary_logic_math_SmallIntegerSingletonFactory;
static import org_allbinary_media_graphics_geography_map_GeographicMapCellTypeFactory;

class GeographicMapCellType : JObjectBase
{
    alias LogUtil = org_allbinary_logic_communication_log_LogUtil.LogUtil;
    alias SmallIntegerSingletonFactory = org_allbinary_logic_math_SmallIntegerSingletonFactory.SmallIntegerSingletonFactory;
    alias GeographicMapCellTypeFactory = org_allbinary_media_graphics_geography_map_GeographicMapCellTypeFactory.GeographicMapCellTypeFactory;
    LogUtil logUtil;
    private int type;
    private static __gshared GeographicMapCellType[] jcell_NULL_GEOGRAPHIC_MAP_CELL_TYPE_ARRAY;
    static ref GeographicMapCellType[] NULL_GEOGRAPHIC_MAP_CELL_TYPE_ARRAY() { jclinit(); return jcell_NULL_GEOGRAPHIC_MAP_CELL_TYPE_ARRAY; }
    private static __gshared GeographicMapCellType jcell_NULL_GEOGRAPHIC_MAP_CELL_TYPE;
    static ref GeographicMapCellType NULL_GEOGRAPHIC_MAP_CELL_TYPE() { jclinit(); return jcell_NULL_GEOGRAPHIC_MAP_CELL_TYPE; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_NULL_GEOGRAPHIC_MAP_CELL_TYPE_ARRAY = new GeographicMapCellType[](0);
    jcell_NULL_GEOGRAPHIC_MAP_CELL_TYPE = new GeographicMapCellType(Integer.MIN_VALUE, 0);
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_GeographicMapCellType()
{
    this.logUtil = LogUtil.getInstance();
}
    

    this(int type, int reset)
    {
        this.jfields_GeographicMapCellType();
        this.type = type;
        if (type != Integer.MIN_VALUE) {
            GeographicMapCellTypeFactory geographicMapCellTypeFactory = GeographicMapCellTypeFactory.getInstance();
            GeographicMapCellType[] geographicMapCellTypeArray = geographicMapCellTypeFactory.getGeographicMapCellTypeArray();
            if (geographicMapCellTypeArray[type] is null || reset == 1) {
                geographicMapCellTypeArray[type] = this;
            } else {
                if (reset != -1) {
                    throw jthrowable(new JRuntimeException());
                }
            }
        }
    }
    

    int getType()
    {
        return this.type;
    }
    

    override string toString()
    {
        return jstr(SmallIntegerSingletonFactory.getInstance().getAt(this.type));
    }
}

