/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2026 AllBinary 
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
module org_allbinary_logic_ABSystemWrapper;

import jall;

class ABSystemWrapper : JObjectBase
{
    private static __gshared ABSystemWrapper jcell_instance;
    private static ref ABSystemWrapper instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new ABSystemWrapper();
}
    

    static ABSystemWrapper getInstance()
    {
        return ABSystemWrapper.instance;
    }
    

    void arraycopy(JObject src, int srcPos, JObject dest, int destPos, int length)
    {
        System.arraycopy(src, srcPos, dest, destPos, length);
    }
    

    long currentTimeMillis()
    {
        return System.currentTimeMillis();
    }
}

