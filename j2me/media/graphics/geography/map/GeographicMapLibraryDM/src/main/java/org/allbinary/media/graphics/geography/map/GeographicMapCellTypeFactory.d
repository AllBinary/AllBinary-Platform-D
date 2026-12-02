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
module org_allbinary_media_graphics_geography_map_GeographicMapCellTypeFactory;

import jall;
static import org_allbinary_logic_communication_log_LogUtil;
static import org_allbinary_media_graphics_geography_map_GeographicMapCellType;

class GeographicMapCellTypeFactory : JObjectBase
{
    alias LogUtil = org_allbinary_logic_communication_log_LogUtil.LogUtil;
    alias GeographicMapCellType = org_allbinary_media_graphics_geography_map_GeographicMapCellType.GeographicMapCellType;
    LogUtil logUtil;
    private GeographicMapCellType[] geographicMapCellTypeArray;
    private static __gshared GeographicMapCellTypeFactory jcell_instance;
    private static ref GeographicMapCellTypeFactory instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new GeographicMapCellTypeFactory();
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_GeographicMapCellTypeFactory()
{
    this.logUtil = LogUtil.getInstance();
    this.geographicMapCellTypeArray = new GeographicMapCellType[](512);
}

this()
{
    this.jfields_GeographicMapCellTypeFactory();
}
    

    static GeographicMapCellTypeFactory getInstance()
    {
        return GeographicMapCellTypeFactory.instance;
    }
    

    GeographicMapCellType get(int type)
    {
        return this.geographicMapCellTypeArray[type];
    }
    

    GeographicMapCellType[] getGeographicMapCellTypeArray()
    {
        return this.geographicMapCellTypeArray;
    }
    

    int getStartType()
    {
        throw jthrowable(new JRuntimeException());
    }
    

    int getEndType()
    {
        throw jthrowable(new JRuntimeException());
    }
    

    int getEmptyType()
    {
        throw jthrowable(new JRuntimeException());
    }
    

    bool isPath(GeographicMapCellType cellType)
    {
        throw jthrowable(new JRuntimeException());
    }
}

