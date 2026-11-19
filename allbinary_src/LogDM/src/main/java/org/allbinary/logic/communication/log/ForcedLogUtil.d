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
module org_allbinary_logic_communication_log_ForcedLogUtil;

import jall;
static import org_allbinary_string_CommonStrings;
static import org_allbinary_logic_communication_log_PreLogUtil;

class ForcedLogUtil : JObjectBase
{
    alias CommonStrings = org_allbinary_string_CommonStrings.CommonStrings;
    alias PreLogUtil = org_allbinary_logic_communication_log_PreLogUtil.PreLogUtil;
    

    static void log(string message, JObject anyType)
    {
        try {
            throw jthrowable(new JException(message));
        } catch (JException e) {
            PreLogUtil.putOE(CommonStrings.getInstance().EXCEPTION, anyType, "log", e);
        }
    }
}

