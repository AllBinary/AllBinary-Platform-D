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
module org_allbinary_logic_java_exception_ExceptionUtil;

import jall;
static import java_io_ByteArrayOutputStream;
static import java_io_PrintStream;

//ActualPlatform
class ExceptionUtil : JObjectBase
{
    alias ByteArrayOutputStream = java_io_ByteArrayOutputStream.ByteArrayOutputStream;
    alias PrintStream = java_io_PrintStream.PrintStream;
    private string NONE = "No Stack Trace";
    private static __gshared ExceptionUtil jcell_instance;
    private static ref ExceptionUtil instance() { jclinit(); return jcell_instance; }
    private static __gshared JException jcell_PRETEND_EXCEPTION;
    static ref JException PRETEND_EXCEPTION() { jclinit(); return jcell_PRETEND_EXCEPTION; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new ExceptionUtil();
    jcell_PRETEND_EXCEPTION = new JException("Not Really An Exception");
}
    

    static ExceptionUtil getInstance()
    {
        return ExceptionUtil.instance;
    }
    

    this()
    {
    }
    

    string getStackTrace(JThrowable e)
    {
        if (e !is null) {
            ByteArrayOutputStream byteArrayOutputStream = new ByteArrayOutputStream();
            PrintStream printStream = new PrintStream(byteArrayOutputStream);
            e.printStackTrace(printStream);
            string output = jstr(byteArrayOutputStream);
            return JString.newString(output);
        }
        return this.NONE;
    }
}

