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
module org_allbinary_resources_KeyValueFactory;

import jall;
static import org_allbinary_logic_StdUtil;
static import org_allbinary_util_ABHashtable;

class KeyValueFactory : JObjectBase
{
    alias StdUtil = org_allbinary_logic_StdUtil.StdUtil;
    alias ABHashtable = org_allbinary_util_ABHashtable.ABHashtable;
    ABHashtable MAP;
    private static __gshared KeyValueFactory jcell_instance;
    private static ref KeyValueFactory instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new KeyValueFactory();
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_KeyValueFactory()
{
    this.MAP = StdUtil.getInstance().createHashtable();
}

this()
{
    this.jfields_KeyValueFactory();
}
    

    static KeyValueFactory getInstance()
    {
        return KeyValueFactory.instance;
    }
    

    string get(string key)
    {
        if (!this.MAP.containsKey(key)) {
            return key;
        }
        return jstringOf(this.MAP.get(key));
    }
}

