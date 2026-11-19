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
module org_allbinary_logic_communication_log_LogFactory;

import jall;
static import org_allbinary_logic_NullUtil;
static import org_allbinary_logic_string_StringUtil;
static import org_allbinary_logic_communication_log_Log;

//ActualPlatform
class LogFactory : JObjectBase
{
    alias NullUtil = org_allbinary_logic_NullUtil.NullUtil;
    alias StringUtil = org_allbinary_logic_string_StringUtil.StringUtil;
    alias Log = org_allbinary_logic_communication_log_Log.Log;
    private static __gshared Log jcell_LOG;
    static ref Log LOG() { jclinit(); return jcell_LOG; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_LOG = new Log(StringUtil.getInstance().EMPTY_STRING, NullUtil.getInstance().NULL_OBJECT, StringUtil.getInstance().EMPTY_STRING, NullUtil.getInstance().NULL_OBJECT);
}
    

    static Log getInstanceD()
    {
        StringUtil stringUtil = StringUtil.getInstance();
        NullUtil nullUtil = NullUtil.getInstance();
        return new Log(stringUtil.EMPTY_STRING, nullUtil.NULL_OBJECT, stringUtil.EMPTY_STRING, nullUtil.NULL_OBJECT);
    }
    

    static Log getInstance(string specialMessage, JObject anyType, string functionName, JObject exception)
    {
        return new Log(specialMessage, anyType, functionName, exception);
    }
    

    static Log getInstanceF(string specialMessage, JObject anyType, string functionName)
    {
        return LogFactory.LOG;
    }
}

