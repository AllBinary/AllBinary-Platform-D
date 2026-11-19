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
module org_allbinary_logic_communication_log_LogFormatUtil;

import jall;

//NoPlatform
class LogFormatUtil : JObjectBase
{
    private static __gshared LogFormatUtil jcell_instance;
    private static ref LogFormatUtil instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new LogFormatUtil();
}
    

    static LogFormatUtil getInstance()
    {
        return LogFormatUtil.instance;
    }
    

    this()
    {
    }
    

    string get(string className, string functionName, string specialMessage, JObject exception)
    {
        throw jthrowable(new JRuntimeException());
    }
    

    string getS(string className, string functionName, string specialMessage)
    {
        throw jthrowable(new JRuntimeException());
    }
    

    string getO(JObject exception)
    {
        throw jthrowable(new JRuntimeException());
    }
}

