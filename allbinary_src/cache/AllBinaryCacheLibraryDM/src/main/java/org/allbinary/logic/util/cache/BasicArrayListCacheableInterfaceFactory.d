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
module org_allbinary_logic_util_cache_BasicArrayListCacheableInterfaceFactory;

import jall;
static import org_allbinary_logic_util_cache_CacheableInterfaceFactoryInterface;
static import org_allbinary_logic_util_cache_BasicArrayListCacheable;
static import org_allbinary_logic_util_cache_CacheableInterface;

class BasicArrayListCacheableInterfaceFactory : JObjectBase, org_allbinary_logic_util_cache_CacheableInterfaceFactoryInterface.CacheableInterfaceFactoryInterface
{
    alias CacheableInterfaceFactoryInterface = org_allbinary_logic_util_cache_CacheableInterfaceFactoryInterface.CacheableInterfaceFactoryInterface;
    alias BasicArrayListCacheable = org_allbinary_logic_util_cache_BasicArrayListCacheable.BasicArrayListCacheable;
    alias CacheableInterface = org_allbinary_logic_util_cache_CacheableInterface.CacheableInterface;
    

    CacheableInterface getInstance(JObject key)
    {
        return new BasicArrayListCacheable();
    }
}

