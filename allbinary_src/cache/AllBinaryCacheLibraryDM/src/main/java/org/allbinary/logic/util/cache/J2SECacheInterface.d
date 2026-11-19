/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2022 AllBinary 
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
module org_allbinary_logic_util_cache_J2SECacheInterface;

import jall;
static import java_util_Set;
static import org_allbinary_logic_util_cache_AutomaticCacheInterface;

interface J2SECacheInterface : JObject, org_allbinary_logic_util_cache_AutomaticCacheInterface.AutomaticCacheInterface
{
    alias Set = java_util_Set.Set;
    alias AutomaticCacheInterface = org_allbinary_logic_util_cache_AutomaticCacheInterface.AutomaticCacheInterface;
    Set keySet();
}

