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
static import org_allbinary_string_CommonStrings;
static import org_allbinary_logic_communication_log_LogFormatUtil;
static import org_allbinary_logic_communication_log_LogFactory;
static import org_allbinary_logic_communication_log_Log;

//ActualPlatform
class LogUtil : JObjectBase
{
    alias CommonStrings = org_allbinary_string_CommonStrings.CommonStrings;
    alias LogFormatUtil = org_allbinary_logic_communication_log_LogFormatUtil.LogFormatUtil;
    alias LogFactory = org_allbinary_logic_communication_log_LogFactory.LogFactory;
    alias Log = org_allbinary_logic_communication_log_Log.Log;
    private LogFormatUtil logFormatUtil;
    private string LOG_SUCCESS = "org.allbinary: ";
    private static __gshared LogUtil jcell_instance;
    private static ref LogUtil instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new LogUtil();
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_LogUtil()
{
    this.logFormatUtil = LogFormatUtil.getInstance();
}
    

    static LogUtil getInstance()
    {
        return LogUtil.instance;
    }
    

    this()
    {
        this.jfields_LogUtil();
    }
    

    void putL(Log log)
    {
        if (log is LogFactory.LOG) {
            return;
        }
        JObject exception = log.getThrowable();
        if (exception is null) {
            return;
        }
        string specialMessage = log.getSpecialMessage();
        JObject anyType = log.getObject();
        string functionName = log.getFunctionName();
        this.put(specialMessage, anyType, functionName, exception);
    }
    

    void putF(string specialMessage, JObject anyType, string functionName)
    {
    }
    

    void putFS(string specialMessage, string className, string functionName)
    {
    }
    

    void put(string specialMessage, JObject anyType, string functionName, JObject exception)
    {
        string className = CommonStrings.getInstance().EMPTY;
        if (jclassName(anyType) !is null) {
            className = JString.newString(jclassName(anyType));
        }
        string message = this.logFormatUtil.get(className, functionName, specialMessage, exception);
        System.out_print(this.LOG_SUCCESS);
        System.out_println(message);
    }
}

