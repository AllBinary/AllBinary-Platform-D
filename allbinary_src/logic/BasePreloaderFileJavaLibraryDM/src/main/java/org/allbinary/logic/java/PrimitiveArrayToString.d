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
module org_allbinary_logic_java_PrimitiveArrayToString;

import jall;
static import org_allbinary_logic_string_StringMaker;

class PrimitiveArrayToString : JObjectBase
{
    alias StringMaker = org_allbinary_logic_string_StringMaker.StringMaker;
    static if (__traits(hasMember, JObjectBase, "toString") && __traits(getOverloads, JObjectBase, "toString").length > 0) alias toString = JObjectBase.toString;
    

    static string toString(float[] floats)
    {
        StringMaker stringBuffer = new StringMaker();
        for (int index = 0; index < cast(int) floats.length; index++) {
            stringBuffer.appendfloat(floats[index]);
        }
        return jstr(stringBuffer);
    }
}

