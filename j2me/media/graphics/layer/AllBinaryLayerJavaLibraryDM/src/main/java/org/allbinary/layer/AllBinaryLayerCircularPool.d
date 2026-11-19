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
module org_allbinary_layer_AllBinaryLayerCircularPool;

import jall;
static import org_allbinary_logic_util_cache_BaseCircularPool;
static import org_allbinary_util_CircularIndexUtil;
static import org_allbinary_layer_AllBinaryLayerFactoryInterface;

class AllBinaryLayerCircularPool : org_allbinary_logic_util_cache_BaseCircularPool.BaseCircularPool
{
    alias BaseCircularPool = org_allbinary_logic_util_cache_BaseCircularPool.BaseCircularPool;
    alias CircularIndexUtil = org_allbinary_util_CircularIndexUtil.CircularIndexUtil;
    alias AllBinaryLayerFactoryInterface = org_allbinary_layer_AllBinaryLayerFactoryInterface.AllBinaryLayerFactoryInterface;
    

    this()
    {
    }
    

    void initAllBinaryLayerCircularPool(AllBinaryLayerFactoryInterface allbinaryLayerFactoryInterface, int total)
    {
        this.circularIndexUtil = CircularIndexUtil.createInstance(total);
        this.OBJECT_ARRAY = new JObject[](total);
        for (int localIndex = 0; localIndex < total; localIndex++) {
            this.OBJECT_ARRAY[localIndex] = allbinaryLayerFactoryInterface.getInstance();
        }
    }
}

