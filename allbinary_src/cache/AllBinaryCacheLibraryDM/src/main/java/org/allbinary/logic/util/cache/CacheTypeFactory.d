// Generated Code Do Not Modify
module org_allbinary_logic_util_cache_CacheTypeFactory;

import jall;
static import org_allbinary_logic_string_StringUtil;
static import org_allbinary_logic_util_cache_CacheType;

class CacheTypeFactory : JObjectBase
{
    alias StringUtil = org_allbinary_logic_string_StringUtil.StringUtil;
    alias CacheType = org_allbinary_logic_util_cache_CacheType.CacheType;
    CacheType NO_CACHE;
    CacheType CACHE;
    CacheType SET;
    CacheType CACHE_VECTOR;
    private static __gshared CacheTypeFactory jcell_instance;
    private static ref CacheTypeFactory instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new CacheTypeFactory();
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_CacheTypeFactory()
{
    this.NO_CACHE = new CacheType(StringUtil.getInstance().EMPTY_STRING, StringUtil.getInstance().EMPTY_STRING);
    this.CACHE = new CacheType(StringUtil.getInstance().EMPTY_STRING, StringUtil.getInstance().EMPTY_STRING);
    this.SET = new CacheType(StringUtil.getInstance().EMPTY_STRING, "Set");
    this.CACHE_VECTOR = new CacheType(StringUtil.getInstance().EMPTY_STRING, StringUtil.getInstance().EMPTY_STRING);
}

this()
{
    this.jfields_CacheTypeFactory();
}
    

    static CacheTypeFactory getInstance()
    {
        return CacheTypeFactory.instance;
    }
}

