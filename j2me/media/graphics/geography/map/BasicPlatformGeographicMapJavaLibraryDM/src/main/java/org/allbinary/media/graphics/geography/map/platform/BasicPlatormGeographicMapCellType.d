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
module org_allbinary_media_graphics_geography_map_platform_BasicPlatormGeographicMapCellType;

import jall;
static import org_allbinary_logic_math_SmallIntegerSingletonFactory;
static import org_allbinary_media_graphics_geography_map_GeographicMapCellType;
static import org_allbinary_util_BasicArrayList;
static import org_allbinary_util_BasicArrayListS;

class BasicPlatormGeographicMapCellType : JObjectBase
{
    alias SmallIntegerSingletonFactory = org_allbinary_logic_math_SmallIntegerSingletonFactory.SmallIntegerSingletonFactory;
    alias GeographicMapCellType = org_allbinary_media_graphics_geography_map_GeographicMapCellType.GeographicMapCellType;
    alias BasicArrayList = org_allbinary_util_BasicArrayList.BasicArrayList;
    alias BasicArrayListS = org_allbinary_util_BasicArrayListS.BasicArrayListS;
    private int[] types;
    

    static BasicPlatormGeographicMapCellType createType(int type)
    {
        BasicArrayList types = new BasicArrayListS(1);
        types.add(SmallIntegerSingletonFactory.getInstance().getAt(type));
        BasicPlatormGeographicMapCellType basicPlatormGeographicMapCellType = new BasicPlatormGeographicMapCellType(types);
        return basicPlatormGeographicMapCellType;
    }
    

    this(BasicArrayList types)
    {
        int size = types.size();
        int[] typeArray = new int[](size);
        Integer typeAsInteger;
        int type;
        for (int index = 0; index < size; index++) {
            typeAsInteger = (jcast!(Integer)(types.get(index)));
            type = typeAsInteger.intValue();
            new GeographicMapCellType(type, 0);
            typeArray[index] = type;
        }
        this.types = typeArray;
    }
    

    bool isType(GeographicMapCellType type)
    {
        return this.hasType(type.getType());
    }
    

    bool hasType(int type)
    {
        int size = cast(int) types.length;
        for (int index = 0; index < size; index++) {
            if (this.types[index] == type) {
                return true;
            }
        }
        return false;
    }
}

