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
module org_allbinary_logic_system_hardware_SystemHardwareFactory;

import jall;
static import org_allbinary_logic_communication_log_LogUtil;
static import org_allbinary_logic_string_StringMaker;
static import org_allbinary_logic_string_StringUtil;
static import org_allbinary_logic_system_os_GenericOperatingSystem;
static import org_allbinary_string_CommonStrings;
static import org_allbinary_logic_system_hardware_NoHardware;
static import org_allbinary_logic_system_hardware_HardwareInterface;
static import org_allbinary_logic_system_hardware_HardwareFactory;

class SystemHardwareFactory : JObjectBase
{
    alias LogUtil = org_allbinary_logic_communication_log_LogUtil.LogUtil;
    alias StringMaker = org_allbinary_logic_string_StringMaker.StringMaker;
    alias StringUtil = org_allbinary_logic_string_StringUtil.StringUtil;
    alias GenericOperatingSystem = org_allbinary_logic_system_os_GenericOperatingSystem.GenericOperatingSystem;
    alias CommonStrings = org_allbinary_string_CommonStrings.CommonStrings;
    alias NoHardware = org_allbinary_logic_system_hardware_NoHardware.NoHardware;
    alias HardwareInterface = org_allbinary_logic_system_hardware_HardwareInterface.HardwareInterface;
    alias HardwareFactory = org_allbinary_logic_system_hardware_HardwareFactory.HardwareFactory;
    LogUtil logUtil;
    private CommonStrings commonStrings;
    private HardwareInterface hardwareInterface;
    private static __gshared SystemHardwareFactory jcell_instance;
    private static ref SystemHardwareFactory instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new SystemHardwareFactory();
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_SystemHardwareFactory()
{
    this.logUtil = LogUtil.getInstance();
    this.commonStrings = CommonStrings.getInstance();
    this.hardwareInterface = NoHardware.getInstance();
}
    

    static SystemHardwareFactory getInstance_jstatic()
    {
        return SystemHardwareFactory.instance;
    }
    

    this()
    {
        this.jfields_SystemHardwareFactory();
    }
    

    HardwareInterface getInstance(GenericOperatingSystem operatingSystemInterface)
    {
        try {
            if (this.hardwareInterface is NoHardware.getInstance()) {
                this.hardwareInterface = HardwareFactory.getInstance_jstatic().getInstance(operatingSystemInterface);
            }
            this.logUtil.putF("Found Hardware", this, this.commonStrings.CONSTRUCTOR);
        } catch (JException e) {
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.CONSTRUCTOR, e);
        }
        return this.hardwareInterface;
    }
    

    static string static_toString()
    {
        SystemHardwareFactory systemHardwareFactory = SystemHardwareFactory.getInstance_jstatic();
        StringMaker osBuffer = new StringMaker();
        osBuffer.append("Hardware Info: \n");
        if (systemHardwareFactory.hardwareInterface !is null) {
            osBuffer.append(jstr(systemHardwareFactory.hardwareInterface));
        } else {
            osBuffer.append(StringUtil.getInstance().NULL_STRING);
        }
        return jstr(osBuffer);
    }
}

