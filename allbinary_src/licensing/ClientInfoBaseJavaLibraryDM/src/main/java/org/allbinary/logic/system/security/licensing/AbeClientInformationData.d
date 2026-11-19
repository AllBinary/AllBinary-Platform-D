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
module org_allbinary_logic_system_security_licensing_AbeClientInformationData;

import jall;

class AbeClientInformationData : JObjectBase
{
    string KEY = "KEY";
    string NAME = "NAME";
    string VERSION = "VERSION";
    string SPECIALNAME = "SPECIALNAME";
    string LICENSEID = "LICENSEID";
    string LICENSE_TYPE = "LICENSETYPE";
    string PREVIOUSLICENSEID = "PREVIOUSLICENSEID";
    string OSNAME = "OSNAME";
    string OSARCH = "OSARCH";
    string OSVERSION = "OSVERSION";
    string OS = "OS";
    string HARDWARE = "HARDWARE";
    string LICENSESERVERS = "LICENSESERVERS";
    string NEWLICENSE = "NEWLICENSE";
    string ISNEW = "ISNEW";
    string SPECIAL = "SPECIAL";
    private static __gshared AbeClientInformationData jcell_instance;
    private static ref AbeClientInformationData instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new AbeClientInformationData();
}
    

    static AbeClientInformationData getInstance()
    {
        return AbeClientInformationData.instance;
    }
    

    this()
    {
    }
}

