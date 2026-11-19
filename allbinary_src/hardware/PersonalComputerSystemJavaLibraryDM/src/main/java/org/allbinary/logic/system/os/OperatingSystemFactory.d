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
module org_allbinary_logic_system_os_OperatingSystemFactory;

import jall;
static import org_allbinary_logic_communication_log_Log;
static import org_allbinary_logic_communication_log_LogFactory;
static import org_allbinary_logic_communication_log_LogUtil;
static import org_allbinary_logic_communication_log_config_type_LogConfigTypeFactory;
static import org_allbinary_logic_communication_log_config_type_LogConfigTypes;
static import org_allbinary_logic_string_StringMaker;
static import org_allbinary_logic_string_StringUtil;
static import org_allbinary_logic_system_os_linux_LinuxOperatingSystemFactory;
static import org_allbinary_logic_system_os_solaris_SolarisOperatingSystemFactory;
static import org_allbinary_logic_system_os_windows_WindowsOperatingSystemFactory;
static import org_allbinary_string_CommonStrings;
static import org_allbinary_logic_system_os_NoOperatingSystem;
static import org_allbinary_logic_system_os_GenericOperatingSystem;
static import org_allbinary_logic_system_os_OperatingSystems;
static import org_allbinary_logic_system_os_SystemProperties;

class OperatingSystemFactory : JObjectBase
{
    alias Log = org_allbinary_logic_communication_log_Log.Log;
    alias LogFactory = org_allbinary_logic_communication_log_LogFactory.LogFactory;
    alias LogUtil = org_allbinary_logic_communication_log_LogUtil.LogUtil;
    alias LogConfigTypeFactory = org_allbinary_logic_communication_log_config_type_LogConfigTypeFactory.LogConfigTypeFactory;
    alias LogConfigTypes = org_allbinary_logic_communication_log_config_type_LogConfigTypes.LogConfigTypes;
    alias StringMaker = org_allbinary_logic_string_StringMaker.StringMaker;
    alias StringUtil = org_allbinary_logic_string_StringUtil.StringUtil;
    alias LinuxOperatingSystemFactory = org_allbinary_logic_system_os_linux_LinuxOperatingSystemFactory.LinuxOperatingSystemFactory;
    alias SolarisOperatingSystemFactory = org_allbinary_logic_system_os_solaris_SolarisOperatingSystemFactory.SolarisOperatingSystemFactory;
    alias WindowsOperatingSystemFactory = org_allbinary_logic_system_os_windows_WindowsOperatingSystemFactory.WindowsOperatingSystemFactory;
    alias CommonStrings = org_allbinary_string_CommonStrings.CommonStrings;
    alias NoOperatingSystem = org_allbinary_logic_system_os_NoOperatingSystem.NoOperatingSystem;
    alias GenericOperatingSystem = org_allbinary_logic_system_os_GenericOperatingSystem.GenericOperatingSystem;
    alias OperatingSystems = org_allbinary_logic_system_os_OperatingSystems.OperatingSystems;
    alias SystemProperties = org_allbinary_logic_system_os_SystemProperties.SystemProperties;
    LogUtil logUtil;
    private CommonStrings commonStrings;
    private GenericOperatingSystem genericOperatingSystem;
    private bool hasDetected = false;
    private static __gshared OperatingSystemFactory jcell_instance;
    private static ref OperatingSystemFactory instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new OperatingSystemFactory();
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_OperatingSystemFactory()
{
    this.logUtil = LogUtil.getInstance();
    this.commonStrings = CommonStrings.getInstance();
    this.genericOperatingSystem = NoOperatingSystem.NO_OPERATING_SYSTEM;
}
    

    static OperatingSystemFactory getInstance()
    {
        return OperatingSystemFactory.instance;
    }
    

    this()
    {
        this.jfields_OperatingSystemFactory();
    }
    

    GenericOperatingSystem getOperatingSystemInstance()
    {
        try {
            OperatingSystems operatingSystems = OperatingSystems.getInstance();
            SystemProperties systemProperties = SystemProperties.getInstance();
            string osName = systemProperties.getName();
            string osArch = systemProperties.getArch();
            string osVersion = systemProperties.getVersion();
            if (!this.hasDetected) {
                this.logUtil.putF("osName: " ~ osName, this, this.commonStrings.GET_INSTANCE);
                this.hasDetected = true;
                if (jstring_indexOf(osName, operatingSystems.LINUX) >= 0) {
                    if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().FACTORYERROR)) {
                        this.logUtil.putF("Found a Linux OS", this, this.commonStrings.GET_INSTANCE);
                    }
                    this.genericOperatingSystem = LinuxOperatingSystemFactory.getInstance().getOperatingSystemInstance();
                } else if (jstring_indexOf(osName, operatingSystems.WINDOWS) >= 0) {
                    if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().FACTORYERROR)) {
                        this.logUtil.putF("Found a Windows OS", this, this.commonStrings.GET_INSTANCE);
                    }
                    this.genericOperatingSystem = WindowsOperatingSystemFactory.getInstance().getOperatingSystemInstance();
                } else if (jstring_indexOf(osName, operatingSystems.SOLARIS) >= 0) {
                    if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().FACTORYERROR)) {
                        this.logUtil.putF("Found a Solaris OS", this, this.commonStrings.GET_INSTANCE);
                    }
                    this.genericOperatingSystem = SolarisOperatingSystemFactory.getInstance().getOperatingSystemInstance();
                } else {
                    throw jthrowable(new JException(jstr(new StringMaker().append("OS Not Supported: ").append(osName))));
                }
                Log log = LogFactory.getInstanceF(jstr(new StringMaker().append("OperatingSystem Info: ").append(StringUtil.getInstance().toString(this.genericOperatingSystem))), this, this.commonStrings.GET_INSTANCE);
                System.out_println(jstr(log));
                this.logUtil.putL(log);
            }
            return this.genericOperatingSystem;
        } catch (JException e) {
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().FACTORYERROR)) {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.GET_INSTANCE, e);
            }
            return NoOperatingSystem.NO_OPERATING_SYSTEM;
        }
        return null;
    }
}

