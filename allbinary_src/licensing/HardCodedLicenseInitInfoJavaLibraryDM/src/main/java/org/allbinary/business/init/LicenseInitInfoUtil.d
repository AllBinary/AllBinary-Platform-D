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
module org_allbinary_business_init_LicenseInitInfoUtil;

import jall;
static import org_allbinary_business_init_LicenseInitInfo;

class LicenseInitInfoUtil : JObjectBase
{
    alias LicenseInitInfo = org_allbinary_business_init_LicenseInitInfo.LicenseInitInfo;
    string INITFILENAME = "licenseinitdata.dat";
    string ABOUT = "about";
    string PRIVACY_POLICY = "privacy_policy";
    private string OFFICIAL_ALLBINARY_SERVICES_SERVER = "https://services.allbinary.com/LicServ/serverssl.php";
    private static __gshared LicenseInitInfoUtil jcell_instance;
    private static ref LicenseInitInfoUtil instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new LicenseInitInfoUtil();
}
    

    static LicenseInitInfoUtil getInstance()
    {
        return LicenseInitInfoUtil.instance;
    }
    

    void setFilePath(string filePath)
    {
    }
    

    this()
    {
    }
    

    void write(LicenseInitInfo initData)
    {
    }
    

    LicenseInitInfo read()
    {
        return this.readAgain(0);
    }
    

    LicenseInitInfo readAgain(int initializeCounter)
    {
        LicenseInitInfo licenseInitInfo = new LicenseInitInfo();
        licenseInitInfo.clearServers();
        licenseInitInfo.addServer(this.OFFICIAL_ALLBINARY_SERVICES_SERVER);
        return licenseInitInfo;
    }
}

