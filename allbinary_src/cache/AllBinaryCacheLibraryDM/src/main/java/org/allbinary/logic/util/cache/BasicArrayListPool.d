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
module org_allbinary_logic_util_cache_BasicArrayListPool;

import jall;
static import org_allbinary_util_BasicArrayList;
static import org_allbinary_logic_util_cache_AbstractArrayListPool;
static import org_allbinary_logic_util_cache_CacheableInterfaceFactoryInterface;
static import org_allbinary_logic_util_cache_CacheableInterface;
static import org_allbinary_logic_util_cache_BasicArrayListCacheable;

class BasicArrayListPool : org_allbinary_logic_util_cache_AbstractArrayListPool.AbstractArrayListPool
{
    alias BasicArrayList = org_allbinary_util_BasicArrayList.BasicArrayList;
    alias AbstractArrayListPool = org_allbinary_logic_util_cache_AbstractArrayListPool.AbstractArrayListPool;
    alias CacheableInterfaceFactoryInterface = org_allbinary_logic_util_cache_CacheableInterfaceFactoryInterface.CacheableInterfaceFactoryInterface;
    alias CacheableInterface = org_allbinary_logic_util_cache_CacheableInterface.CacheableInterface;
    alias BasicArrayListCacheable = org_allbinary_logic_util_cache_BasicArrayListCacheable.BasicArrayListCacheable;
    static if (__traits(hasMember, org_allbinary_logic_util_cache_AbstractArrayListPool.AbstractArrayListPool, "clear") && __traits(getOverloads, org_allbinary_logic_util_cache_AbstractArrayListPool.AbstractArrayListPool, "clear").length > 0) alias clear = org_allbinary_logic_util_cache_AbstractArrayListPool.AbstractArrayListPool.clear;
    static if (__traits(hasMember, org_allbinary_logic_util_cache_AbstractArrayListPool.AbstractArrayListPool, "remove") && __traits(getOverloads, org_allbinary_logic_util_cache_AbstractArrayListPool.AbstractArrayListPool, "remove").length > 0) alias remove = org_allbinary_logic_util_cache_AbstractArrayListPool.AbstractArrayListPool.remove;
    

    this(CacheableInterfaceFactoryInterface cacheableInterfaceFactoryInterface)
    {
        super(cacheableInterfaceFactoryInterface);
    }
    

    override void clear()
    {
        this.buffers.clear();
    }
    

    override CacheableInterface remove(JObject key)
    {
        int size = this.buffers.size();
        if (size > 0) {
            return jcast!(CacheableInterface)(this.buffers.removeAt(size - 1));
        } else {
            return this.cacheableInterfaceFactoryInterface.getInstance(key);
        }
        return null;
    }
    

    void addAll(BasicArrayList usedList)
    {
        for (int index = usedList.size(); --index >= 0; ) {
            CacheableInterface anyType = jcast!(CacheableInterface)(usedList.objectArray[index]);
            this.add(anyType);
        }
        usedList.clear();
    }
    

    void releaseUsedBackToPool(BasicArrayList usedList)
    {
        for (int index = usedList.size(); --index >= 0; ) {
            BasicArrayListCacheable list = jcast!(BasicArrayListCacheable)(usedList.objectArray[index]);
            if (list.size() == 0) {
                usedList.removeAt(index);
                this.add(list);
            }
        }
    }
}

