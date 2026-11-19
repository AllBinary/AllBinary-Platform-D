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
module org_allbinary_logic_system_os_NoOperatingSystem;

import jall;
static import org_allbinary_logic_system_os_GenericOperatingSystem;

class NoOperatingSystem : org_allbinary_logic_system_os_GenericOperatingSystem.GenericOperatingSystem
{
    alias GenericOperatingSystem = org_allbinary_logic_system_os_GenericOperatingSystem.GenericOperatingSystem;
    private static __gshared GenericOperatingSystem jcell_NO_OPERATING_SYSTEM;
    static ref GenericOperatingSystem NO_OPERATING_SYSTEM() { jclinit(); return jcell_NO_OPERATING_SYSTEM; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_NO_OPERATING_SYSTEM = new GenericOperatingSystem();
}
    

    this()
    {
    }
}

