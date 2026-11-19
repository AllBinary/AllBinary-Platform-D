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
module org_allbinary_logic_util_cache_NoCacheableFactory;

import jall;
static import org_allbinary_logic_util_cache_CacheableInterfaceFactoryInterface;
static import org_allbinary_logic_util_cache_CacheableInterface;

class NoCacheableFactory : JObjectBase, org_allbinary_logic_util_cache_CacheableInterfaceFactoryInterface.CacheableInterfaceFactoryInterface
{
    alias CacheableInterfaceFactoryInterface = org_allbinary_logic_util_cache_CacheableInterfaceFactoryInterface.CacheableInterfaceFactoryInterface;
    alias CacheableInterface = org_allbinary_logic_util_cache_CacheableInterface.CacheableInterface;
    

    this()
    {
    }
    

    CacheableInterface getInstance(JObject key)
    {
        throw jthrowable(new JException("This Factory Does Not"));
    }
}

