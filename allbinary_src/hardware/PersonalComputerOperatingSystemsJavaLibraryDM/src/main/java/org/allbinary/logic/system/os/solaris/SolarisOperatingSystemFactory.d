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
module org_allbinary_logic_system_os_solaris_SolarisOperatingSystemFactory;

import jall;
static import org_allbinary_logic_communication_log_LogUtil;
static import org_allbinary_logic_communication_log_config_type_LogConfigTypeFactory;
static import org_allbinary_logic_communication_log_config_type_LogConfigTypes;
static import org_allbinary_logic_system_os_GenericOperatingSystem;
static import org_allbinary_logic_system_os_NoOperatingSystem;
static import org_allbinary_logic_system_os_OperatingSystems;
static import org_allbinary_logic_system_os_SystemProperties;
static import org_allbinary_string_CommonStrings;
static import org_allbinary_logic_system_os_solaris_SolarisOS;

class SolarisOperatingSystemFactory : JObjectBase
{
    alias LogUtil = org_allbinary_logic_communication_log_LogUtil.LogUtil;
    alias LogConfigTypeFactory = org_allbinary_logic_communication_log_config_type_LogConfigTypeFactory.LogConfigTypeFactory;
    alias LogConfigTypes = org_allbinary_logic_communication_log_config_type_LogConfigTypes.LogConfigTypes;
    alias GenericOperatingSystem = org_allbinary_logic_system_os_GenericOperatingSystem.GenericOperatingSystem;
    alias NoOperatingSystem = org_allbinary_logic_system_os_NoOperatingSystem.NoOperatingSystem;
    alias OperatingSystems = org_allbinary_logic_system_os_OperatingSystems.OperatingSystems;
    alias SystemProperties = org_allbinary_logic_system_os_SystemProperties.SystemProperties;
    alias CommonStrings = org_allbinary_string_CommonStrings.CommonStrings;
    alias SolarisOS = org_allbinary_logic_system_os_solaris_SolarisOS.SolarisOS;
    LogUtil logUtil;
    private static __gshared SolarisOperatingSystemFactory jcell_instance;
    private static ref SolarisOperatingSystemFactory instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new SolarisOperatingSystemFactory();
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_SolarisOperatingSystemFactory()
{
    this.logUtil = LogUtil.getInstance();
}
    

    static SolarisOperatingSystemFactory getInstance()
    {
        return SolarisOperatingSystemFactory.instance;
    }
    

    this()
    {
        this.jfields_SolarisOperatingSystemFactory();
    }
    

    GenericOperatingSystem getOperatingSystemInstance()
    {
        try {
            OperatingSystems operatingSystems = OperatingSystems.getInstance();
            string osName = SystemProperties.getInstance().getName();
            GenericOperatingSystem operatingSystemInterface;
            if (jstring_compareTo(osName, operatingSystems.SOLARIS) == 0) {
                operatingSystemInterface = new SolarisOS();
            } else {
                if (operatingSystems.isUnknownSpecificOSAllowed()) {
                    operatingSystemInterface = new SolarisOS();
                } else {
                    throw jthrowable(new JException("Specific Solaris OS Not Supported: " ~ osName));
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

