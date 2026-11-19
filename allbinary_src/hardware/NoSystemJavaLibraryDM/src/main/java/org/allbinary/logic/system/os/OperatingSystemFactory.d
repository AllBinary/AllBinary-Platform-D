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
static import org_allbinary_logic_communication_log_LogUtil;
static import org_allbinary_logic_string_StringMaker;
static import org_allbinary_string_CommonStrings;
static import org_allbinary_logic_system_os_NoOperatingSystem;
static import org_allbinary_logic_system_os_GenericOperatingSystem;

class OperatingSystemFactory : JObjectBase
{
    alias LogUtil = org_allbinary_logic_communication_log_LogUtil.LogUtil;
    alias StringMaker = org_allbinary_logic_string_StringMaker.StringMaker;
    alias CommonStrings = org_allbinary_string_CommonStrings.CommonStrings;
    alias NoOperatingSystem = org_allbinary_logic_system_os_NoOperatingSystem.NoOperatingSystem;
    alias GenericOperatingSystem = org_allbinary_logic_system_os_GenericOperatingSystem.GenericOperatingSystem;
    LogUtil logUtil;
    private GenericOperatingSystem genericOperatingSystem;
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
        CommonStrings commonStrings = CommonStrings.getInstance();
        try {
            string osString = jstr(new StringMaker().append("OperatingSystem Info: ").append(jstr(this.genericOperatingSystem)));
            System.out_println(osString);
            this.logUtil.putF(osString, this, commonStrings.GET_INSTANCE);
        } catch (JException e) {
            this.logUtil.put(commonStrings.EXCEPTION, this, commonStrings.GET_INSTANCE, e);
        }
        return this.genericOperatingSystem;
    }
}

