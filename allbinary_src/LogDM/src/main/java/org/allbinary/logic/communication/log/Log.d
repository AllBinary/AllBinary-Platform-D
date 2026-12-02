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
module org_allbinary_logic_communication_log_Log;

import jall;
static import org_allbinary_string_CommonStrings;
static import org_allbinary_logic_communication_log_LogFormatUtil;

class Log : JObjectBase
{
    alias CommonStrings = org_allbinary_string_CommonStrings.CommonStrings;
    alias LogFormatUtil = org_allbinary_logic_communication_log_LogFormatUtil.LogFormatUtil;
    private LogFormatUtil logFormatUtil;
    private string specialMessage;
    private JObject anyType;
    private string functionName;
    private JObject exception;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_Log()
{
    this.logFormatUtil = LogFormatUtil.getInstance();
}
    

    this(string specialMessage, JObject anyType, string functionName, JObject exception)
    {
        this.jfields_Log();
        this.specialMessage = specialMessage;
        this.anyType = anyType;
        this.functionName = functionName;
        this.exception = exception;
    }
    

    string getSpecialMessage()
    {
        return this.specialMessage;
    }
    

    JObject getObject()
    {
        return jboxAny(this.anyType);
    }
    

    string getFunctionName()
    {
        return this.functionName;
    }
    

    JObject getThrowable()
    {
        return jboxAny(this.exception);
    }
    

    override string toString()
    {
        string className = CommonStrings.getInstance().EMPTY;
        string clazz = jclassName(this.anyType);
        if (clazz !is null) {
            className = clazz;
        }
        return this.logFormatUtil.get(className, this.functionName, this.specialMessage, this.exception);
    }
}

