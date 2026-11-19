// Generated Code Do Not Modify
module org_allbinary_logic_util_cache_PoolTypeFactory;

import jall;
static import org_allbinary_logic_util_cache_PoolType;
static import org_allbinary_logic_util_cache_CacheTypeFactory;

class PoolTypeFactory : JObjectBase
{
    alias PoolType = org_allbinary_logic_util_cache_PoolType.PoolType;
    alias CacheTypeFactory = org_allbinary_logic_util_cache_CacheTypeFactory.CacheTypeFactory;
    PoolType VECTOR_POOL;
    private static __gshared PoolTypeFactory jcell_instance;
    private static ref PoolTypeFactory instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new PoolTypeFactory();
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_PoolTypeFactory()
{
    this.VECTOR_POOL = new PoolType(CacheTypeFactory.getInstance().NO_CACHE);
}

this()
{
    this.jfields_PoolTypeFactory();
}
    

    static PoolTypeFactory getInstance()
    {
        return PoolTypeFactory.instance;
    }
}

