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
module org_allbinary_logic_util_cache_BasicArrayListCacheable;

import jall;
static import org_allbinary_logic_string_StringUtil;
static import org_allbinary_util_BasicArrayListD;
static import org_allbinary_logic_util_cache_CacheableInterface;

class BasicArrayListCacheable : org_allbinary_util_BasicArrayListD.BasicArrayListD, org_allbinary_logic_util_cache_CacheableInterface.CacheableInterface
{
    alias StringUtil = org_allbinary_logic_string_StringUtil.StringUtil;
    alias BasicArrayListD = org_allbinary_util_BasicArrayListD.BasicArrayListD;
    alias CacheableInterface = org_allbinary_logic_util_cache_CacheableInterface.CacheableInterface;
    

    JObject getKey()
    {
        return jbox(StringUtil.getInstance().EMPTY_STRING);
    }
}

