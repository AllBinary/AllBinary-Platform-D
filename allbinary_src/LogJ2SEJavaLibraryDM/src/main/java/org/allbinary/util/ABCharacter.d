/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2026 AllBinary 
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
module org_allbinary_util_ABCharacter;

import jall;

class ABCharacter : JObjectBase
{
    static if (__traits(hasMember, JObjectBase, "toString") && __traits(getOverloads, JObjectBase, "toString").length > 0) alias toString = JObjectBase.toString;
    

    static string toString(wchar ch)
    {
        return jstr(ch);
    }
}

