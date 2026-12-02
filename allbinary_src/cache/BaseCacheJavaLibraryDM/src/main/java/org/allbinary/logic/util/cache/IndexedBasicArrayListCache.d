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
module org_allbinary_logic_util_cache_IndexedBasicArrayListCache;

import jall;
static import org_allbinary_string_CommonStrings;
static import org_allbinary_logic_util_cache_BaseBasicArrayListCache;
static import org_allbinary_logic_util_cache_CacheInterface;
static import org_allbinary_logic_util_cache_CacheableInterface;

class IndexedBasicArrayListCache : org_allbinary_logic_util_cache_BaseBasicArrayListCache.BaseBasicArrayListCache, org_allbinary_logic_util_cache_CacheInterface.CacheInterface
{
    alias CommonStrings = org_allbinary_string_CommonStrings.CommonStrings;
    alias BaseBasicArrayListCache = org_allbinary_logic_util_cache_BaseBasicArrayListCache.BaseBasicArrayListCache;
    alias CacheInterface = org_allbinary_logic_util_cache_CacheInterface.CacheInterface;
    alias CacheableInterface = org_allbinary_logic_util_cache_CacheableInterface.CacheableInterface;
    CommonStrings commonStrings;
    private int size = 0;
    int index = 0;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_IndexedBasicArrayListCache()
{
    this.commonStrings = CommonStrings.getInstance();
}
    

    static IndexedBasicArrayListCache createCache(int size)
    {
        IndexedBasicArrayListCache indexedBasicArrayListCache = new IndexedBasicArrayListCache();
        indexedBasicArrayListCache.init_(size);
        return indexedBasicArrayListCache;
    }
    

    this()
    {
        this.jfields_IndexedBasicArrayListCache();
    }
    

    void init_(int size)
    {
        if (this.size < size) {
            this.list.ensureCapacity(size);
            for (int index = size - 1; index >= this.size; index--) {
                this.addDefault();
            }
            this.size = size;
        }
    }
    

    JObject getAt(int index)
    {
        return jboxAny(this.list.objectArray[index]);
    }
    

    void addDefault()
    {
    }
    

    void addObject(JObject anyType)
    {
        this.list.add(anyType);
    }
    

    void add(CacheableInterface cacheableInterface)
    {
        this.list.add(cacheableInterface);
    }
    

    void addArray(CacheableInterface[] cacheableInterfaces)
    {
        throw jthrowable(new JException("No Imple"));
    }
    

    void clear()
    {
        this.index = 0;
    }
}

