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
module org_allbinary_logic_communication_log_PreLogUtil;

import jall;
static import org_allbinary_logic_NullUtil;

//NoPlatform
class PreLogUtil : JObjectBase
{
    alias NullUtil = org_allbinary_logic_NullUtil.NullUtil;
    

    this()
    {
    }
    

    static void put(string specialMessage, JObject anyType, string functionName)
    {
        PreLogUtil.putOE(specialMessage, anyType, functionName, NullUtil.getInstance().NULL_OBJECT);
    }
    

    static void putOE(string specialMessage, JObject anyType, string functionName, JObject exception)
    {
        throw jthrowable(new JRuntimeException());
    }
    

    static void putSE(string specialMessage, string className, string functionName, JObject exception)
    {
        throw jthrowable(new JRuntimeException());
    }
}

