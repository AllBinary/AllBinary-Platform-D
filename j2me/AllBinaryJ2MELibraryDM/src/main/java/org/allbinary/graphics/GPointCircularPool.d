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
module org_allbinary_graphics_GPointCircularPool;

import jall;
static import org_allbinary_logic_util_cache_BaseCircularPool;
static import org_allbinary_util_CircularIndexUtil;
static import org_allbinary_graphics_CustomGPoint;

class GPointCircularPool : org_allbinary_logic_util_cache_BaseCircularPool.BaseCircularPool
{
    alias BaseCircularPool = org_allbinary_logic_util_cache_BaseCircularPool.BaseCircularPool;
    alias CircularIndexUtil = org_allbinary_util_CircularIndexUtil.CircularIndexUtil;
    alias CustomGPoint = org_allbinary_graphics_CustomGPoint.CustomGPoint;
    

    this(int size)
    {
        this.circularIndexUtil = CircularIndexUtil.createInstance(size);
        this.OBJECT_ARRAY = new JObject[](size);
        for (int index = size - 1; index >= 0; index--) {
            this.OBJECT_ARRAY[index] = CustomGPoint.getInstance3(0, 0);
        }
    }
}

