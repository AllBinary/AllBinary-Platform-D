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
module org_allbinary_logic_io_AbIOSystem;

import jall;

class AbIOSystem : JObjectBase
{
    private string type = "java.io";
    private static __gshared AbIOSystem jcell_instance;
    private static ref AbIOSystem instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new AbIOSystem();
}
    

    static AbIOSystem getInstance()
    {
        return AbIOSystem.instance;
    }
    

    string getType()
    {
        return this.type;
    }
    

    bool isType(string type)
    {
        if (jstring_compareTo(this.type, type) == 0) {
            return true;
        } else {
            return false;
        }
        return false;
    }
}

