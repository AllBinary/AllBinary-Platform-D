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
module org_allbinary_logic_system_hardware_HardwareFactory;

import jall;
static import org_allbinary_logic_system_os_OperatingSystemInterface;
static import org_allbinary_logic_system_hardware_NoHardware;
static import org_allbinary_logic_system_hardware_HardwareInterface;

class HardwareFactory : JObjectBase
{
    alias OperatingSystemInterface = org_allbinary_logic_system_os_OperatingSystemInterface.OperatingSystemInterface;
    alias NoHardware = org_allbinary_logic_system_hardware_NoHardware.NoHardware;
    alias HardwareInterface = org_allbinary_logic_system_hardware_HardwareInterface.HardwareInterface;
    private HardwareInterface SINGLETON;
    private static __gshared HardwareFactory jcell_instance;
    private static ref HardwareFactory instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new HardwareFactory();
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_HardwareFactory()
{
    this.SINGLETON = NoHardware.getInstance();
}
    

    static HardwareFactory getInstance_jstatic()
    {
        return HardwareFactory.instance;
    }
    

    this()
    {
        this.jfields_HardwareFactory();
    }
    

    HardwareInterface getInstance(OperatingSystemInterface os)
    {
        try {
            return this.SINGLETON;
        } catch (JException e) {
            throw jthrowable(e);
        }
        return null;
    }
}

