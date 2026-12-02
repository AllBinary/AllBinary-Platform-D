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
module org_allbinary_logic_string_StringUtil;

import jall;

class StringUtil : JObjectBase
{
    string INIT_STRING;
    string NULL_STRING = "null";
    string EMPTY_STRING = "";
    string[] ONE_EMPTY_STRING_ARRAY;
    string[][] ONE_EMPTY_STRING_ARRAY_OF_ARRAYS;
    private string[] stringArray;
    private static __gshared StringUtil jcell_instance;
    private static ref StringUtil instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new StringUtil();
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_StringUtil()
{
    this.INIT_STRING = JString.newString("");
    this.ONE_EMPTY_STRING_ARRAY = jtyped(cast(string[])[this.EMPTY_STRING]);
    this.ONE_EMPTY_STRING_ARRAY_OF_ARRAYS = new string[][](0, 0);
    this.stringArray = new string[](0);
}
    static if (__traits(hasMember, JObjectBase, "toString") && __traits(getOverloads, JObjectBase, "toString").length > 0) alias toString = JObjectBase.toString;
    

    static StringUtil getInstance()
    {
        return StringUtil.instance;
    }
    

    this()
    {
        this.jfields_StringUtil();
    }
    

    string getNonNull(string string_)
    {
        return string_;
    }
    

    string[] getArrayInstance()
    {
        return this.stringArray;
    }
    

    int count(string string_, wchar aChar)
    {
        int count = 0;
        int size = jlength(string_);
        for (int index = 0; index < size; index++) {
            if (jstring_charAt(string_, index) == aChar) {
                count++;
            }
        }
        return count;
    }
    

    string toString(JObject anyType)
    {
        if (anyType !is null) {
            return jstr(anyType);
        } else {
            return this.NULL_STRING;
        }
        return null;
    }
}

