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
module org_allbinary_business_init_LicenseInitInfo;

import jall;
static import org_allbinary_debug_DebugFactory;
static import org_allbinary_debug_NoDebug;
static import org_allbinary_logic_string_StringUtil;
static import org_allbinary_util_BasicArrayList;
static import org_allbinary_util_BasicArrayListD;

class LicenseInitInfo : JObjectBase
{
    alias DebugFactory = org_allbinary_debug_DebugFactory.DebugFactory;
    alias NoDebug = org_allbinary_debug_NoDebug.NoDebug;
    alias StringUtil = org_allbinary_logic_string_StringUtil.StringUtil;
    alias BasicArrayList = org_allbinary_util_BasicArrayList.BasicArrayList;
    alias BasicArrayListD = org_allbinary_util_BasicArrayListD.BasicArrayListD;
    private string id;
    private BasicArrayList serverVector;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_LicenseInitInfo()
{
    this.id = StringUtil.getInstance().EMPTY_STRING;
    this.serverVector = new BasicArrayListD();
}
    

    this()
    {
        this.jfields_LicenseInitInfo();
    }
    

    string getLicenseId()
    {
        return this.id;
    }
    

    string getServer(int index)
    {
        return jstringOf(this.serverVector.objectArray[index]);
    }
    

    int getNumberOfServers()
    {
        return this.serverVector.size();
    }
    

    void setLicenseId(string value)
    {
        this.id = value;
    }
    

    void clearServers()
    {
        this.serverVector = new BasicArrayListD();
    }
    

    void setServer(string value, int index)
    {
        this.serverVector.addAt(index, jbox(value));
    }
    

    void addServer(string value)
    {
        this.serverVector.add(jbox(value));
    }
    

    BasicArrayList getServerList()
    {
        return this.serverVector;
    }
    

    void setServerList(BasicArrayList servers)
    {
        if (DebugFactory.getInstance() == NoDebug.getInstance()) {
            this.serverVector = servers;
        }
    }
}

