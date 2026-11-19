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
module org_allbinary_logic_util_cache_CachePolicyFactory;

import jall;
static import org_allbinary_logic_util_cache_CachePolicy;

class CachePolicyFactory : JObjectBase
{
    alias CachePolicy = org_allbinary_logic_util_cache_CachePolicy.CachePolicy;
    string NAME = "lru";
    CachePolicy MAX_TIME_THOUSAND_MAX;
    CachePolicy THIRTY_MINUTES_TEN_THOUSAND_MAX;
    CachePolicy THIRTY_MINUTES_FIFTY_THOUSAND_MAX;
    CachePolicy ONE_MINUTE_FIVE_MAX;
    CachePolicy ONE_MINUTE_TEN_MAX;
    CachePolicy ONE_MINUTE_ONE_HUNDRED_MAX;
    private static __gshared CachePolicyFactory jcell_instance;
    private static ref CachePolicyFactory instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new CachePolicyFactory();
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_CachePolicyFactory()
{
    this.MAX_TIME_THOUSAND_MAX = new CachePolicy(this.NAME, Long.MAX_VALUE, 1000);
    this.THIRTY_MINUTES_TEN_THOUSAND_MAX = new CachePolicy(this.NAME, 1000 * 60 * 30, 10000);
    this.THIRTY_MINUTES_FIFTY_THOUSAND_MAX = new CachePolicy(this.NAME, 1000 * 60 * 30, 100000);
    this.ONE_MINUTE_FIVE_MAX = new CachePolicy(this.NAME, 1000 * 60 * 1, 5);
    this.ONE_MINUTE_TEN_MAX = new CachePolicy(this.NAME, 1000 * 60 * 1, 10);
    this.ONE_MINUTE_ONE_HUNDRED_MAX = new CachePolicy(this.NAME, 1000 * 60 * 1, 100);
}

this()
{
    this.jfields_CachePolicyFactory();
}
    

    static CachePolicyFactory getInstance()
    {
        return CachePolicyFactory.instance;
    }
}

