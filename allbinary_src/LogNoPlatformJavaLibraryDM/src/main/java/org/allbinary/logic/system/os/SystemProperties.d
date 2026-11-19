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
module org_allbinary_logic_system_os_SystemProperties;

import jall;

//NoPlatform
class SystemProperties : JObjectBase
{
    private static __gshared SystemProperties jcell_instance;
    private static ref SystemProperties instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new SystemProperties();
}
    

    static SystemProperties getInstance()
    {
        return SystemProperties.instance;
    }
    

    this()
    {
    }
    

    string getName()
    {
        throw jthrowable(new JRuntimeException());
    }
    

    string getArch()
    {
        throw jthrowable(new JRuntimeException());
    }
    

    string getVersion()
    {
        throw jthrowable(new JRuntimeException());
    }
    

    string getUserHomePath()
    {
        throw jthrowable(new JRuntimeException());
    }
}

