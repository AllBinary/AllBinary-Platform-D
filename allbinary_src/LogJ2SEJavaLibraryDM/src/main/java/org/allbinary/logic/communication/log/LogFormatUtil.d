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
static import org_allbinary_logic_NullUtil;
static import org_allbinary_logic_java_exception_ExceptionUtil;
static import org_allbinary_logic_string_StringMaker;
static import org_allbinary_logic_string_StringUtil;
static import org_allbinary_string_CommonLabels;
static import org_allbinary_string_CommonSeps;
static import org_allbinary_time_TimeStampUtil;

//ActualPlatform
class LogFormatUtil : JObjectBase
{
    alias NullUtil = org_allbinary_logic_NullUtil.NullUtil;
    alias ExceptionUtil = org_allbinary_logic_java_exception_ExceptionUtil.ExceptionUtil;
    alias StringMaker = org_allbinary_logic_string_StringMaker.StringMaker;
    alias StringUtil = org_allbinary_logic_string_StringUtil.StringUtil;
    alias CommonLabels = org_allbinary_string_CommonLabels.CommonLabels;
    alias CommonSeps = org_allbinary_string_CommonSeps.CommonSeps;
    alias TimeStampUtil = org_allbinary_time_TimeStampUtil.TimeStampUtil;
    private TimeStampUtil timeStampUtil;
    private CommonSeps commonSeps;
    private string NONE = "None";
    private string LOG_ERROR = "\nLog-Error: ";
    private string EMPTY = "Empty";
    private string STACK_TRACE = "\nStack Trace: ";
    private string TIME = "Time: ";
    private string CLASS_NAME;
    private string FUNCTION_CALL;
    private string SPECIAL_MESSAGE = "> ";
    private StringUtil stringUtil;
    private ExceptionUtil exceptionUtil;
    private NullUtil nullUtil;
    private static __gshared LogFormatUtil jcell_instance;
    private static ref LogFormatUtil instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new LogFormatUtil();
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_LogFormatUtil()
{
    this.timeStampUtil = TimeStampUtil.getInstance();
    this.commonSeps = CommonSeps.getInstance();
    this.CLASS_NAME = this.commonSeps.SPACE;
    this.FUNCTION_CALL = CommonLabels.getInstance().COLON_SEP;
    this.stringUtil = StringUtil.getInstance();
    this.exceptionUtil = ExceptionUtil.getInstance();
    this.nullUtil = NullUtil.getInstance();
}
    

    static LogFormatUtil getInstance()
    {
        return LogFormatUtil.instance;
    }
    

    this()
    {
        this.jfields_LogFormatUtil();
    }
    

    string get(string className, string functionName, string specialMessage, JObject exception)
    {
        StringMaker stringBuffer = this.getF(className, functionName);
        stringBuffer.append(this.getO(exception));
        stringBuffer.append(this.SPECIAL_MESSAGE);
        stringBuffer.append(specialMessage);
        stringBuffer.append(this.commonSeps.NEW_LINE);
        return jstr(stringBuffer);
    }
    

    string getS(string className, string functionName, string specialMessage)
    {
        StringMaker stringBuffer = this.getF(className, functionName);
        stringBuffer.append(this.SPECIAL_MESSAGE);
        stringBuffer.append(specialMessage);
        stringBuffer.append(this.commonSeps.NEW_LINE);
        return jstr(stringBuffer);
    }
    

    private StringMaker getF(string className, string functionName)
    {
        StringMaker stringBuffer = new StringMaker();
        stringBuffer.append(this.TIME);
        stringBuffer.append(this.timeStampUtil.getAsString());
        stringBuffer.append(this.CLASS_NAME);
        stringBuffer.append(className);
        stringBuffer.append(this.FUNCTION_CALL);
        stringBuffer.append(functionName);
        return stringBuffer;
    }
    

    string getO(JObject exception)
    {
        if (exception !is this.nullUtil.NULL_OBJECT) {
            StringMaker stringBuffer = new StringMaker();
            stringBuffer.append(this.LOG_ERROR);
            string exceptionAsString = jstr(exception);
            stringBuffer.append(exceptionAsString);
            stringBuffer.append(this.STACK_TRACE);
            if (exception !is this.nullUtil.NULL_OBJECT) {
                stringBuffer.append(this.exceptionUtil.getStackTrace(jcast!(JThrowable)(exception)));
            } else {
                stringBuffer.append(this.stringUtil.NULL_STRING);
            }
            return jstr(stringBuffer);
        } else {
            return StringUtil.getInstance().EMPTY_STRING;
        }
        return null;
    }
}

