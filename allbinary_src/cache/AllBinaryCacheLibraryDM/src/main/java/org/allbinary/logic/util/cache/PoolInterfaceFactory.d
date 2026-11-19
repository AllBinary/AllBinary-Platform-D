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
module org_allbinary_logic_util_cache_PoolInterfaceFactory;

import jall;
static import org_allbinary_logic_util_cache_PoolInterface;
static import org_allbinary_logic_util_cache_CacheableInterfaceFactoryInterface;
static import org_allbinary_logic_util_cache_PoolType;
static import org_allbinary_logic_util_cache_CachePolicy;

class PoolInterfaceFactory : JObjectBase
{
    alias PoolInterface = org_allbinary_logic_util_cache_PoolInterface.PoolInterface;
    alias CacheableInterfaceFactoryInterface = org_allbinary_logic_util_cache_CacheableInterfaceFactoryInterface.CacheableInterfaceFactoryInterface;
    alias PoolType = org_allbinary_logic_util_cache_PoolType.PoolType;
    alias CachePolicy = org_allbinary_logic_util_cache_CachePolicy.CachePolicy;
    

    this()
    {
    }
    

    static PoolInterface getInstance(CacheableInterfaceFactoryInterface cacheableInterfaceFactoryInterface, PoolType poolType, CachePolicy cachePolicy)
    {
        throw jthrowable(new JException("No Such PoolType: " ~ jstr(poolType)));
    }
}

