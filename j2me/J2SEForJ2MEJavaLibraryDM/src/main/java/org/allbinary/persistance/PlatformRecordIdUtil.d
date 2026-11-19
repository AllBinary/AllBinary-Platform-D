/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2022 AllBinary 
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
module org_allbinary_persistance_PlatformRecordIdUtil;

import jall;
static import org_allbinary_logic_string_StringMaker;
static import org_allbinary_logic_system_security_licensing_AbeClientInformationInterface;
static import org_allbinary_string_CommonSeps;

class PlatformRecordIdUtil : JObjectBase
{
    alias StringMaker = org_allbinary_logic_string_StringMaker.StringMaker;
    alias AbeClientInformationInterface = org_allbinary_logic_system_security_licensing_AbeClientInformationInterface.AbeClientInformationInterface;
    alias CommonSeps = org_allbinary_string_CommonSeps.CommonSeps;
    private string PLATFORM_SHORT_NAME = "JSE";
    private static __gshared PlatformRecordIdUtil jcell_instance;
    private static ref PlatformRecordIdUtil instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new PlatformRecordIdUtil();
}
    

    static PlatformRecordIdUtil getInstance()
    {
        return PlatformRecordIdUtil.instance;
    }
    

    string getRecordId(AbeClientInformationInterface abeClientInformation, string baseRecordId)
    {
        return jstr(new StringMaker().append(abeClientInformation.toShortString()).append(CommonSeps.getInstance().UNDERSCORE).append(this.PLATFORM_SHORT_NAME).append(baseRecordId));
    }
}

