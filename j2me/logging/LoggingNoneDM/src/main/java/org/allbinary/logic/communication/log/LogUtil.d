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
module org_allbinary_logic_communication_log_LogUtil;

import jall;
static import org_allbinary_logic_communication_log_Log;

//ActualPlatform
class LogUtil : JObjectBase
{
    alias Log = org_allbinary_logic_communication_log_Log.Log;
    private static __gshared LogUtil jcell_instance;
    private static ref LogUtil instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new LogUtil();
}
    

    static LogUtil getInstance()
    {
        return LogUtil.instance;
    }
    

    this()
    {
    }
    

    void putP(Log log)
    {
    }
    

    void putF(string specialMessage, JObject anyType, string functionName)
    {
    }
    

    void putFS(string specialMessage, string className, string functionName)
    {
    }
    

    void put(string specialMessage, JObject anyType, string functionName, JObject exception)
    {
    }
}

