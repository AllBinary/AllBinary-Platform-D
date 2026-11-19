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
module org_allbinary_logic_system_loader_WebappClassLoaderInfo;

import jall;
static import org_allbinary_logic_NullUtil;

class WebappClassLoaderInfo : JObjectBase
{
    alias NullUtil = org_allbinary_logic_NullUtil.NullUtil;
    private static __gshared JObject jcell_classLoader;
    private static ref JObject classLoader() { jclinit(); return jcell_classLoader; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_classLoader = NullUtil.getInstance().NULL_OBJECT;
}
    

    this()
    {
    }
    

    static void setLoader(ClassLoader classLoader)
    {
        WebappClassLoaderInfo.classLoader = classLoader;
    }
    

    static ClassLoader getLoader()
    {
        return jcast!(ClassLoader)(WebappClassLoaderInfo.classLoader);
    }
}

