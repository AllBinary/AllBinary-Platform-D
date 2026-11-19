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
module org_allbinary_logic_util_cache_PoolType;

import jall;
static import org_allbinary_logic_util_cache_CacheType;

class PoolType : JObjectBase
{
    alias CacheType = org_allbinary_logic_util_cache_CacheType.CacheType;
    private CacheType cacheType;
    

    this(CacheType cacheType)
    {
        this.cacheType = cacheType;
    }
    

    CacheType getCacheType()
    {
        return this.cacheType;
    }
    

    override string toString()
    {
        string POOL_TYPE = "PoolType: ";
        return POOL_TYPE ~ jstr(this.getCacheType());
    }
}

