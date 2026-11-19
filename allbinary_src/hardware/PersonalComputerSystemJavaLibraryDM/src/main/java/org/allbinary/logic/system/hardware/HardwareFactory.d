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
static import org_allbinary_logic_system_os_GenericOperatingSystem;
static import org_allbinary_logic_system_os_OperatingSystems;
static import org_allbinary_logic_system_hardware_linux_LinuxHardware;
static import org_allbinary_logic_system_hardware_windows_WindowsHardware;
static import org_allbinary_logic_system_hardware_HardwareInterface;

class HardwareFactory : JObjectBase
{
    alias GenericOperatingSystem = org_allbinary_logic_system_os_GenericOperatingSystem.GenericOperatingSystem;
    alias OperatingSystems = org_allbinary_logic_system_os_OperatingSystems.OperatingSystems;
    alias LinuxHardware = org_allbinary_logic_system_hardware_linux_LinuxHardware.LinuxHardware;
    alias WindowsHardware = org_allbinary_logic_system_hardware_windows_WindowsHardware.WindowsHardware;
    alias HardwareInterface = org_allbinary_logic_system_hardware_HardwareInterface.HardwareInterface;
    private static __gshared HardwareFactory jcell_instance;
    private static ref HardwareFactory instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new HardwareFactory();
}
    

    static HardwareFactory getInstance_jstatic()
    {
        return HardwareFactory.instance;
    }
    

    this()
    {
    }
    

    static HardwareInterface getInstance_jstatic(GenericOperatingSystem os)
    {
        try {
            OperatingSystems operatingSystems = OperatingSystems.getInstance();
            if (jstring_compareTo(os.getName(), operatingSystems.LINUX) == 0) {
                return jcast!(HardwareInterface)(new LinuxHardware());
            } else if (jstring_indexOf(os.getName(), operatingSystems.WINDOWS) >= 0) {
                return jcast!(HardwareInterface)(new WindowsHardware());
            }
            throw jthrowable(new JException("No Hardware Imp for: " ~ os.getName()));
        } catch (JException e) {
            throw jthrowable(e);
        }
        return null;
    }
}

