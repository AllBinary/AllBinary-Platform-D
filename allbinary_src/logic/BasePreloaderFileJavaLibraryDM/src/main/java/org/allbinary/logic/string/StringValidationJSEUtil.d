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
module org_allbinary_logic_string_StringValidationJSEUtil;

import jall;

class StringValidationJSEUtil : JObjectBase
{
    

    this()
    {
    }
    

    static bool isBlank(string string_)
    {
        int len = jlength(string_);
        for (int i = 0; i < len; i++) {
            wchar c = jstring_charAt(string_, i);
            if (Character.isWhitespace(c) == false) {
                return false;
            }
        }
        return true;
    }
}

