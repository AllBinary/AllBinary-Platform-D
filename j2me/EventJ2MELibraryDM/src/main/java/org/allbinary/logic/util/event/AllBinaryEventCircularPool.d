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
module org_allbinary_logic_util_event_AllBinaryEventCircularPool;

import jall;
static import org_allbinary_logic_util_cache_BaseCircularPool;
static import org_allbinary_util_CircularIndexUtil;
static import org_allbinary_logic_util_event_AllBinaryEventObjectFactoryInterface;

class AllBinaryEventCircularPool : org_allbinary_logic_util_cache_BaseCircularPool.BaseCircularPool
{
    alias BaseCircularPool = org_allbinary_logic_util_cache_BaseCircularPool.BaseCircularPool;
    alias CircularIndexUtil = org_allbinary_util_CircularIndexUtil.CircularIndexUtil;
    alias AllBinaryEventObjectFactoryInterface = org_allbinary_logic_util_event_AllBinaryEventObjectFactoryInterface.AllBinaryEventObjectFactoryInterface;
    

    this(int max)
    {
        this.OBJECT_ARRAY = new JObject[](max);
        this.circularIndexUtil = CircularIndexUtil.createInstance(max);
    }
    

    void initAllBinaryEventCircularPool(AllBinaryEventObjectFactoryInterface allBinaryEventObjectFactoryInterface)
    {
        this.circularIndexUtil.setIndex(0);
        int size = this.circularIndexUtil.getSize();
        for (int index = 0; index < size; index++) {
            this.OBJECT_ARRAY[index] = allBinaryEventObjectFactoryInterface.getInstance();
        }
    }
}

