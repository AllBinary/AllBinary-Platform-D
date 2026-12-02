/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2025 AllBinary 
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
module org_allbinary_TsUtil;

import jall;

//None - Do not use
class TsUtil : JObjectBase
{
    private static __gshared TsUtil jcell_instance;
    private static ref TsUtil instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new TsUtil();
}
    static if (__traits(hasMember, JObjectBase, "hashCode") && __traits(getOverloads, JObjectBase, "hashCode").length > 0) alias hashCode = JObjectBase.hashCode;
    

    static TsUtil getInstance()
    {
        return TsUtil.instance;
    }
    

    int hashCode(JObject anyType)
    {
        return anyType.hashCode();
    }
    

    void waitFor(JObject any, long timeoutMillis)
    {
        JObject anyType = any;
        anyType.wait(timeoutMillis);
    }
    

    byte[] getRecord(JObject anyType, int recordId)
    {
        return new byte[](0);
    }
    

    int compareTo(string a, string b)
    {
        return jstring_compareTo(a, b);
    }
    

    bool equalIgnoreCase(string a, string b)
    {
        return jstring_equalsIgnoreCase(a, b);
    }
    

    bool equalsNotstring(JObject anyType, JObject object2)
    {
        return anyType.equals(object2);
    }
    

    int toNumberFromChar(wchar value)
    {
        return cast(int) (value);
    }
    

    int toNumber(int value)
    {
        return value;
    }
    

    byte[] getByteArray(string string_)
    {
        return jstring_getBytes(string_);
    }
    

    bool isItemListener(JObject owner)
    {
        return false;
    }
    

    void printAvailableMethods(JObject anyType)
    {
    }
    

    void gc()
    {
        System.gc();
    }
}

