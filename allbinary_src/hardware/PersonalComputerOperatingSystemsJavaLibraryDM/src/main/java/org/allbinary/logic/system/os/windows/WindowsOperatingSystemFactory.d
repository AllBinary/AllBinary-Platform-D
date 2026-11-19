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
module org_allbinary_logic_system_os_windows_WindowsOperatingSystemFactory;

import jall;
static import org_allbinary_logic_communication_log_LogUtil;
static import org_allbinary_logic_communication_log_config_type_LogConfigTypeFactory;
static import org_allbinary_logic_communication_log_config_type_LogConfigTypes;
static import org_allbinary_logic_system_os_GenericOperatingSystem;
static import org_allbinary_logic_system_os_NoOperatingSystem;
static import org_allbinary_logic_system_os_OperatingSystems;
static import org_allbinary_logic_system_os_SystemProperties;
static import org_allbinary_string_CommonStrings;
static import org_allbinary_logic_system_os_windows_WindowsOS;

class WindowsOperatingSystemFactory : JObjectBase
{
    alias LogUtil = org_allbinary_logic_communication_log_LogUtil.LogUtil;
    alias LogConfigTypeFactory = org_allbinary_logic_communication_log_config_type_LogConfigTypeFactory.LogConfigTypeFactory;
    alias LogConfigTypes = org_allbinary_logic_communication_log_config_type_LogConfigTypes.LogConfigTypes;
    alias GenericOperatingSystem = org_allbinary_logic_system_os_GenericOperatingSystem.GenericOperatingSystem;
    alias NoOperatingSystem = org_allbinary_logic_system_os_NoOperatingSystem.NoOperatingSystem;
    alias OperatingSystems = org_allbinary_logic_system_os_OperatingSystems.OperatingSystems;
    alias SystemProperties = org_allbinary_logic_system_os_SystemProperties.SystemProperties;
    alias CommonStrings = org_allbinary_string_CommonStrings.CommonStrings;
    alias WindowsOS = org_allbinary_logic_system_os_windows_WindowsOS.WindowsOS;
    LogUtil logUtil;
    private static __gshared WindowsOperatingSystemFactory jcell_instance;
    private static ref WindowsOperatingSystemFactory instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new WindowsOperatingSystemFactory();
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_WindowsOperatingSystemFactory()
{
    this.logUtil = LogUtil.getInstance();
}
    

    static WindowsOperatingSystemFactory getInstance()
    {
        return WindowsOperatingSystemFactory.instance;
    }
    

    this()
    {
        this.jfields_WindowsOperatingSystemFactory();
    }
    

    GenericOperatingSystem getOperatingSystemInstance()
    {
        try {
            OperatingSystems operatingSystems = OperatingSystems.getInstance();
            string osName = SystemProperties.getInstance().getName();
            GenericOperatingSystem operatingSystemInterface;
            if (jstring_compareTo(osName, operatingSystems.WINDOWS_NT) == 0) {
                operatingSystemInterface = new WindowsOS();
            } else if (jstring_compareTo(osName, operatingSystems.WINDOWS_10) == 0) {
                operatingSystemInterface = new WindowsOS();
            } else if (jstring_compareTo(osName, operatingSystems.WINDOWS_11) == 0) {
                operatingSystemInterface = new WindowsOS();
            } else if (jstring_compareTo(osName, operatingSystems.WINDOWS2000) == 0) {
                operatingSystemInterface = new WindowsOS();
            } else if (jstring_compareTo(osName, operatingSystems.WINDOWS_XP) == 0) {
                operatingSystemInterface = new WindowsOS();
            } else if (jstring_compareTo(osName, operatingSystems.WINDOWS_VISTA) == 0) {
                operatingSystemInterface = new WindowsOS();
            } else {
                if (operatingSystems.isUnknownSpecificOSAllowed()) {
                    operatingSystemInterface = new WindowsOS();
                } else {
                    throw jthrowable(new JException("Specific Windows OS Not Supported: " ~ osName));
                }
            }
            return operatingSystemInterface;
        } catch (JException e) {
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().FACTORYERROR)) {
                CommonStrings commonStrings = CommonStrings.getInstance();
                this.logUtil.put(commonStrings.EXCEPTION, this, commonStrings.GET_INSTANCE, e);
            }
            return NoOperatingSystem.NO_OPERATING_SYSTEM;
        }
        return null;
    }
}

