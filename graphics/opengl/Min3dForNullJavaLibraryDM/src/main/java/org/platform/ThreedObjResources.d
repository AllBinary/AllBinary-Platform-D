/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2025 AllBinary 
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
module org_platform_ThreedObjResources;

import jall;
static import org_allbinary_logic_StdUtil;
static import org_allbinary_util_ABHashtable;

class ThreedObjResources : JObjectBase
{
    alias StdUtil = org_allbinary_logic_StdUtil.StdUtil;
    alias ABHashtable = org_allbinary_util_ABHashtable.ABHashtable;
    ABHashtable hashtable;
    private static __gshared ThreedObjResources jcell_instance;
    private static ref ThreedObjResources instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new ThreedObjResources();
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_ThreedObjResources()
{
    this.hashtable = StdUtil.getInstance().createHashtable();
}

this()
{
    this.jfields_ThreedObjResources();
}
    

    static ThreedObjResources getInstance()
    {
        return ThreedObjResources.instance;
    }
    

    string get(string resourceName)
    {
        string resourceName2 = jstringOf(this.hashtable.get(resourceName));
        if (resourceName2 !is null) {
            return resourceName2;
        }
        return resourceName;
    }
}

