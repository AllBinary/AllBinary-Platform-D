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
module org_allbinary_logic_system_security_licensing_AbeClientInformation;

import jall;
static import org_allbinary_business_init_LicenseInitInfo;
static import org_allbinary_business_init_LicenseInitInfoUtil;
static import org_allbinary_logic_communication_log_LogUtil;
static import org_allbinary_logic_communication_log_PreLogUtil;
static import org_allbinary_logic_string_StringMaker;
static import org_allbinary_logic_string_StringValidationUtil;
static import org_allbinary_logic_system_os_OperatingSystemFactory;
static import org_allbinary_string_CommonStrings;
static import org_allbinary_logic_system_security_licensing_ClientInformation;

//This is the information sent to the license server
class AbeClientInformation : org_allbinary_logic_system_security_licensing_ClientInformation.ClientInformation
{
    alias LicenseInitInfo = org_allbinary_business_init_LicenseInitInfo.LicenseInitInfo;
    alias LicenseInitInfoUtil = org_allbinary_business_init_LicenseInitInfoUtil.LicenseInitInfoUtil;
    alias LogUtil = org_allbinary_logic_communication_log_LogUtil.LogUtil;
    alias PreLogUtil = org_allbinary_logic_communication_log_PreLogUtil.PreLogUtil;
    alias StringMaker = org_allbinary_logic_string_StringMaker.StringMaker;
    alias StringValidationUtil = org_allbinary_logic_string_StringValidationUtil.StringValidationUtil;
    alias OperatingSystemFactory = org_allbinary_logic_system_os_OperatingSystemFactory.OperatingSystemFactory;
    alias CommonStrings = org_allbinary_string_CommonStrings.CommonStrings;
    alias ClientInformation = org_allbinary_logic_system_security_licensing_ClientInformation.ClientInformation;
    LogUtil logUtil;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_AbeClientInformation()
{
    this.logUtil = LogUtil.getInstance();
}
    static if (__traits(hasMember, org_allbinary_logic_system_security_licensing_ClientInformation.ClientInformation, "init_") && __traits(getOverloads, org_allbinary_logic_system_security_licensing_ClientInformation.ClientInformation, "init_").length > 0) alias init_ = org_allbinary_logic_system_security_licensing_ClientInformation.ClientInformation.init_;
    

    this(string name, string version_, string specialName, string shortName)
    {
        super(name, version_, specialName, shortName);
        this.jfields_AbeClientInformation();
    }
    

    override void init_()
    {
        try {
            this.setOperatingSystemInterface(OperatingSystemFactory.getInstance().getOperatingSystemInstance());
            LicenseInitInfo licenseInitInfo = LicenseInitInfoUtil.getInstance().read();
            this.setLicenseId(licenseInitInfo.getLicenseId());
            this.setLicenseServers(licenseInitInfo.getServerList());
            StringValidationUtil stringValidationUtil = StringValidationUtil.getInstance();
            if (stringValidationUtil.isEmpty(this.getLicenseId())) {
                string NONE = "No License Id";
                this.setLicenseId(NONE);
            }
            CommonStrings commonStrings = CommonStrings.getInstance();
            PreLogUtil.put(jstr(new StringMaker().append("Special Name: ").append(this.getSpecialName())), this, commonStrings.CONSTRUCTOR);
        } catch (JException e) {
            LogUtil logUtil = LogUtil.getInstance();
            CommonStrings commonStrings = CommonStrings.getInstance();
            logUtil.put(commonStrings.EXCEPTION, this, commonStrings.CONSTRUCTOR, e);
        }
    }
}

