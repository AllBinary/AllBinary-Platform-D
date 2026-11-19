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
module org_allbinary_logic_communication_http_HttpData;

import jall;
static import org_allbinary_string_CommonSeps;

class HttpData : JObjectBase
{
    alias CommonSeps = org_allbinary_string_CommonSeps.CommonSeps;
    string EQUALS;
    string PARAM_SEP;
    string URL_PARAM_SEP;
    string URL_LABEL = "Url: ";
    private static __gshared HttpData jcell_instance;
    private static ref HttpData instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new HttpData();
}
    

    static HttpData getInstance()
    {
        return HttpData.instance;
    }
    

    this()
    {
        CommonSeps commonSeps = CommonSeps.getInstance();
        this.EQUALS = commonSeps.EQUALS;
        this.PARAM_SEP = commonSeps.AMPERSAND;
        this.URL_PARAM_SEP = commonSeps.QUESTION;
    }
}

