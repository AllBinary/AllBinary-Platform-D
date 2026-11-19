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
module org_allbinary_logic_system_security_licensing_ClientInformation;

import jall;
static import org_allbinary_TsUtil;
static import org_allbinary_logic_string_StringMaker;
static import org_allbinary_logic_string_StringUtil;
static import org_allbinary_logic_system_hardware_HardwareInterface;
static import org_allbinary_logic_system_hardware_SystemHardwareFactory;
static import org_allbinary_logic_system_os_GenericOperatingSystem;
static import org_allbinary_logic_system_os_NoOperatingSystem;
static import org_allbinary_string_CommonSeps;
static import org_allbinary_util_BasicArrayList;
static import org_allbinary_util_BasicArrayListUtil;
static import org_allbinary_logic_StdUtil;
static import org_allbinary_util_ABHashtable;
static import org_allbinary_logic_system_security_licensing_AbeClientInformationInterface;
static import org_allbinary_logic_system_security_licensing_AbeClientInformationData;

//This is the information sent to the license server
class ClientInformation : JObjectBase, org_allbinary_logic_system_security_licensing_AbeClientInformationInterface.AbeClientInformationInterface
{
    alias TsUtil = org_allbinary_TsUtil.TsUtil;
    alias StringMaker = org_allbinary_logic_string_StringMaker.StringMaker;
    alias StringUtil = org_allbinary_logic_string_StringUtil.StringUtil;
    alias HardwareInterface = org_allbinary_logic_system_hardware_HardwareInterface.HardwareInterface;
    alias SystemHardwareFactory = org_allbinary_logic_system_hardware_SystemHardwareFactory.SystemHardwareFactory;
    alias GenericOperatingSystem = org_allbinary_logic_system_os_GenericOperatingSystem.GenericOperatingSystem;
    alias NoOperatingSystem = org_allbinary_logic_system_os_NoOperatingSystem.NoOperatingSystem;
    alias CommonSeps = org_allbinary_string_CommonSeps.CommonSeps;
    alias BasicArrayList = org_allbinary_util_BasicArrayList.BasicArrayList;
    alias BasicArrayListUtil = org_allbinary_util_BasicArrayListUtil.BasicArrayListUtil;
    alias StdUtil = org_allbinary_logic_StdUtil.StdUtil;
    alias ABHashtable = org_allbinary_util_ABHashtable.ABHashtable;
    alias AbeClientInformationInterface = org_allbinary_logic_system_security_licensing_AbeClientInformationInterface.AbeClientInformationInterface;
    alias AbeClientInformationData = org_allbinary_logic_system_security_licensing_AbeClientInformationData.AbeClientInformationData;
    private GenericOperatingSystem operatingSystemInterface;
    private TsUtil tsUtil;
    private string name;
    private string shortName;
    private string version_;
    private string specialName;
    private bool hardSale = true;
    private string licenseId;
    private BasicArrayList licenseServers;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_ClientInformation()
{
    this.operatingSystemInterface = NoOperatingSystem.NO_OPERATING_SYSTEM;
    this.tsUtil = TsUtil.getInstance();
    this.licenseId = StringUtil.getInstance().EMPTY_STRING;
    this.licenseServers = BasicArrayListUtil.getInstance().getImmutableInstance();
}
    

    this(string name, string version_, string specialName, string shortName)
    {
        this.jfields_ClientInformation();
        this.name = name;
        this.version_ = version_;
        this.specialName = specialName;
        this.shortName = jstr(new StringMaker().append(shortName).append(CommonSeps.getInstance().UNDERSCORE).append(version_));
        this.init_();
    }
    

    void init_()
    {
    }
    

    GenericOperatingSystem getOperatingSystemInterface()
    {
        return this.operatingSystemInterface;
    }
    

    string getName()
    {
        return this.name;
    }
    

    string getSpecialName()
    {
        return this.specialName;
    }
    

    string getVersion()
    {
        return this.version_;
    }
    

    string getLicenseId()
    {
        return this.licenseId;
    }
    

    BasicArrayList getLicenseServers()
    {
        return this.licenseServers;
    }
    

    string getLicenseServer(int index)
    {
        return jstringOf(this.licenseServers.objectArray[index]);
    }
    

    int getNumberOfLicenseServers()
    {
        return this.licenseServers.size();
    }
    

    ABHashtable toHashtable()
    {
        AbeClientInformationData abeClientInformationData = AbeClientInformationData.getInstance();
        GenericOperatingSystem genericOperatingSystem = this.getOperatingSystemInterface();
        ABHashtable clientInfoHashtable = StdUtil.getInstance().createHashtable();
        clientInfoHashtable.put(abeClientInformationData.NAME, this.name);
        clientInfoHashtable.put(abeClientInformationData.VERSION, this.version_);
        clientInfoHashtable.put(abeClientInformationData.SPECIALNAME, this.specialName);
        clientInfoHashtable.put(abeClientInformationData.LICENSEID, this.getLicenseId());
        clientInfoHashtable.put(abeClientInformationData.OSNAME, genericOperatingSystem.getName());
        clientInfoHashtable.put(abeClientInformationData.OSARCH, genericOperatingSystem.getArch());
        clientInfoHashtable.put(abeClientInformationData.OSVERSION, genericOperatingSystem.getVersion());
        clientInfoHashtable.put(abeClientInformationData.OS, jstr(genericOperatingSystem));
        HardwareInterface hardwareInterface = SystemHardwareFactory.getInstance_jstatic().getInstance(genericOperatingSystem);
        string hardwareString = jstr(hardwareInterface);
        clientInfoHashtable.put(abeClientInformationData.HARDWARE, hardwareString);
        return clientInfoHashtable;
    }
    

    bool isSameId(string alicenseId)
    {
        if (this.tsUtil.compareTo(this.getLicenseId(), alicenseId) == 0) {
            return true;
        } else {
            return false;
        }
        return false;
    }
    

    bool isLargerOrDifferentServerList(BasicArrayList list)
    {
        int size = list.size() - 1;
        int currentSize = this.licenseServers.size() - 1;
        if (size > currentSize) {
            return true;
        }
        for (int index = size; index >= 0; index--) {
            string newServerName = jstringOf(list.objectArray[index]);
            for (int index2 = currentSize; index2 >= 0; index2--) {
                string nextOldServerName = jstringOf(this.licenseServers.objectArray[index]);
                if (this.tsUtil.compareTo(newServerName, nextOldServerName) != 0) {
                    return true;
                }
            }
        }
        return false;
    }
    

    void setHardSale(bool hardSale)
    {
        this.hardSale = hardSale;
    }
    

    bool isHardSale()
    {
        return this.hardSale;
    }
    

    void setOperatingSystemInterface(GenericOperatingSystem operatingSystemInterface)
    {
        this.operatingSystemInterface = operatingSystemInterface;
    }
    

    void setLicenseId(string licenseId)
    {
        this.licenseId = licenseId;
    }
    

    void setLicenseServers(BasicArrayList licenseServers)
    {
        this.licenseServers = licenseServers;
    }
    

    string toShortString()
    {
        return this.shortName;
    }
}

