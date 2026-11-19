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
module org_allbinary_logic_system_security_licensing_AbeClientInformationInterface;

import jall;
static import org_allbinary_logic_system_os_GenericOperatingSystem;
static import org_allbinary_util_ABHashtable;
static import org_allbinary_util_BasicArrayList;

interface AbeClientInformationInterface : JObject
{
    alias GenericOperatingSystem = org_allbinary_logic_system_os_GenericOperatingSystem.GenericOperatingSystem;
    alias ABHashtable = org_allbinary_util_ABHashtable.ABHashtable;
    alias BasicArrayList = org_allbinary_util_BasicArrayList.BasicArrayList;
    void init_();
    GenericOperatingSystem getOperatingSystemInterface();
    string getName();
    string getSpecialName();
    string getVersion();
    string getLicenseId();
    BasicArrayList getLicenseServers();
    string getLicenseServer(int index);
    int getNumberOfLicenseServers();
    ABHashtable toHashtable();
    bool isSameId(string alicenseId);
    bool isLargerOrDifferentServerList(BasicArrayList vector);
    bool isHardSale();
    string toShortString();
}

