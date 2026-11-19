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
module org_allbinary_globals_UrlGlobalsInterface;

import jall;
static import org_allbinary_logic_string_StringUtil;

class UrlGlobalsInterface : JObjectBase
{
    alias StringUtil = org_allbinary_logic_string_StringUtil.StringUtil;
    

    string getMainPath()
    {
        return StringUtil.getInstance().EMPTY_STRING;
    }
    

    string getTestHtmlPath()
    {
        return StringUtil.getInstance().EMPTY_STRING;
    }
    

    string getWebappPath()
    {
        return StringUtil.getInstance().EMPTY_STRING;
    }
    

    bool isTestingMode()
    {
        return false;
    }
}

