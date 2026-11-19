/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2007 AllBinary 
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
module org_allbinary_logic_util_cache_AutomaticCacheInterfaceFactory;

import jall;
static import org_allbinary_logic_util_cache_AutomaticCacheInterface;
static import org_allbinary_logic_util_cache_CacheableInterfaceFactoryInterface;
static import org_allbinary_logic_util_cache_CacheType;
static import org_allbinary_logic_util_cache_CachePolicy;

class AutomaticCacheInterfaceFactory : JObjectBase
{
    alias AutomaticCacheInterface = org_allbinary_logic_util_cache_AutomaticCacheInterface.AutomaticCacheInterface;
    alias CacheableInterfaceFactoryInterface = org_allbinary_logic_util_cache_CacheableInterfaceFactoryInterface.CacheableInterfaceFactoryInterface;
    alias CacheType = org_allbinary_logic_util_cache_CacheType.CacheType;
    alias CachePolicy = org_allbinary_logic_util_cache_CachePolicy.CachePolicy;
    

    this()
    {
    }
    

    static AutomaticCacheInterface getInstance(CacheableInterfaceFactoryInterface cacheableInterfaceFactoryInterface, CacheType cacheType, CachePolicy cachePolicy)
    {
        throw jthrowable(new JException("No such " ~ jstr(cacheType)));
    }
}

