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
module org_allbinary_logic_util_cache_AbstractArrayListPool;

import jall;
static import org_allbinary_string_CommonStrings;
static import org_allbinary_util_BasicArrayList;
static import org_allbinary_util_BasicArrayListD;
static import org_allbinary_logic_util_cache_PoolInterface;
static import org_allbinary_logic_util_cache_CacheableInterfaceFactoryInterface;
static import org_allbinary_logic_util_cache_CacheableInterface;

class AbstractArrayListPool : JObjectBase, org_allbinary_logic_util_cache_PoolInterface.PoolInterface
{
    alias CommonStrings = org_allbinary_string_CommonStrings.CommonStrings;
    alias BasicArrayList = org_allbinary_util_BasicArrayList.BasicArrayList;
    alias BasicArrayListD = org_allbinary_util_BasicArrayListD.BasicArrayListD;
    alias PoolInterface = org_allbinary_logic_util_cache_PoolInterface.PoolInterface;
    alias CacheableInterfaceFactoryInterface = org_allbinary_logic_util_cache_CacheableInterfaceFactoryInterface.CacheableInterfaceFactoryInterface;
    alias CacheableInterface = org_allbinary_logic_util_cache_CacheableInterface.CacheableInterface;
    CommonStrings commonStrings;
    BasicArrayList buffers;
    CacheableInterfaceFactoryInterface cacheableInterfaceFactoryInterface;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_AbstractArrayListPool()
{
    this.commonStrings = CommonStrings.getInstance();
    this.buffers = new BasicArrayListD();
}
    

    this(CacheableInterfaceFactoryInterface cacheableInterfaceFactoryInterface)
    {
        this.jfields_AbstractArrayListPool();
        this.cacheableInterfaceFactoryInterface = cacheableInterfaceFactoryInterface;
    }
    

    void clear()
    {
        throw jthrowable(new JException(this.commonStrings.NOT_IMPLEMENTED));
    }
    

    CacheableInterface remove(JObject key)
    {
        throw jthrowable(new JException(this.commonStrings.NOT_IMPLEMENTED));
    }
    

    void add(CacheableInterface cacheableInterface)
    {
        this.buffers.add(cacheableInterface);
    }
    

    void addArray(CacheableInterface[] cacheableInterfaces)
    {
        for (int index = 0; index < cast(int) cacheableInterfaces.length; index++) {
            this.buffers.add(cacheableInterfaces[index]);
        }
    }
}

