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
module org_allbinary_media_graphics_geography_map_topview_BasicTopViewGeographicMapCellType;

import jall;
static import org_allbinary_logic_communication_log_LogUtil;
static import org_allbinary_logic_string_StringMaker;
static import org_allbinary_media_graphics_geography_map_GeographicMapCellType;
static import org_allbinary_media_graphics_geography_map_GeographicMapCellTypeFactory;
static import org_allbinary_media_graphics_geography_map_racetrack_RaceTrackGeographicMapCellType;
static import org_allbinary_string_CommonSeps;
static import org_allbinary_util_BasicArrayList;
static import org_allbinary_util_BasicArrayListS;

class BasicTopViewGeographicMapCellType : JObjectBase
{
    alias LogUtil = org_allbinary_logic_communication_log_LogUtil.LogUtil;
    alias StringMaker = org_allbinary_logic_string_StringMaker.StringMaker;
    alias GeographicMapCellType = org_allbinary_media_graphics_geography_map_GeographicMapCellType.GeographicMapCellType;
    alias GeographicMapCellTypeFactory = org_allbinary_media_graphics_geography_map_GeographicMapCellTypeFactory.GeographicMapCellTypeFactory;
    alias RaceTrackGeographicMapCellType = org_allbinary_media_graphics_geography_map_racetrack_RaceTrackGeographicMapCellType.RaceTrackGeographicMapCellType;
    alias CommonSeps = org_allbinary_string_CommonSeps.CommonSeps;
    alias BasicArrayList = org_allbinary_util_BasicArrayList.BasicArrayList;
    alias BasicArrayListS = org_allbinary_util_BasicArrayListS.BasicArrayListS;
    LogUtil logUtil;
    string name;
    int cost;
    private int[] types;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_BasicTopViewGeographicMapCellType()
{
    this.logUtil = LogUtil.getInstance();
}
    

    static BasicTopViewGeographicMapCellType createType(string name, int type, int cost)
    {
        BasicArrayList types = new BasicArrayListS(1);
        types.add(type);
        return new BasicTopViewGeographicMapCellType(name, types, cost);
    }
    

    this(string name, BasicArrayList types, int cost)
    {
        this.jfields_BasicTopViewGeographicMapCellType();
        int size = types.size();
        int[] typeArray = new int[](size);
        Integer typeAsInteger;
        int type;
        for (int index = 0; index < size; index++) {
            typeAsInteger = (jcast!(Integer)(types.get(index)));
            type = typeAsInteger.intValue();
            if (GeographicMapCellTypeFactory.getInstance().getGeographicMapCellTypeArray()[type] is null) {
                new RaceTrackGeographicMapCellType(name, type, cost, 0);
            } else {
            }
            typeArray[index] = type;
        }
        this.name = name;
        this.cost = cost;
        this.types = typeArray;
    }
    

    bool isType(GeographicMapCellType type)
    {
        return this.hasType(type.getType());
    }
    

    bool hasType(int type)
    {
        int size = cast(int) this.types.length;
        for (int index = 0; index < size; index++) {
            if (this.types[index] == type) {
                return true;
            }
        }
        return false;
    }
    

    int[] getTypes()
    {
        return this.types;
    }
    

    override string toString()
    {
        StringMaker stringMaker = new StringMaker();
        int size = cast(int) this.types.length;
        for (int index = 0; index < size; index++) {
            stringMaker.appendint(this.types[index]).append(CommonSeps.getInstance().COMMA);
        }
        return jstr(stringMaker);
    }
}

