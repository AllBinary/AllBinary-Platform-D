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
module org_allbinary_logic_util_cache_CacheInterfaceFactory;

import jall;
static import org_allbinary_logic_util_cache_CacheInterface;
static import org_allbinary_logic_util_cache_CacheType;
static import org_allbinary_logic_util_cache_CachePolicy;

class CacheInterfaceFactory : JObjectBase
{
    alias CacheInterface = org_allbinary_logic_util_cache_CacheInterface.CacheInterface;
    alias CacheType = org_allbinary_logic_util_cache_CacheType.CacheType;
    alias CachePolicy = org_allbinary_logic_util_cache_CachePolicy.CachePolicy;
    

    this()
    {
    }
    

    static CacheInterface getInstance(CacheType cacheType, CachePolicy cachePolicy)
    {
        throw jthrowable(new JException("No such " ~ jstr(cacheType)));
    }
}

