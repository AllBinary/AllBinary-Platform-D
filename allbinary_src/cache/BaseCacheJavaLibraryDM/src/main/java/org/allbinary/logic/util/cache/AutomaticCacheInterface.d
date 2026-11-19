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
module org_allbinary_logic_util_cache_AutomaticCacheInterface;

import jall;
static import org_allbinary_logic_util_cache_CacheInterface;
static import org_allbinary_logic_util_cache_CacheableInterface;

interface AutomaticCacheInterface : JObject, org_allbinary_logic_util_cache_CacheInterface.CacheInterface
{
    alias CacheInterface = org_allbinary_logic_util_cache_CacheInterface.CacheInterface;
    alias CacheableInterface = org_allbinary_logic_util_cache_CacheableInterface.CacheableInterface;
    CacheableInterface get(JObject key);
}

