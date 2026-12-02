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

//TempBase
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
    

    double longBitsToDouble(long bits)
    {
        return Double.longBitsToDouble(bits);
    }
    

    float intBitsToFloat(int bits)
    {
        return Float.intBitsToFloat(bits);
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
    

    int compareTo(string a, string b)
    {
        return jstring_compareTo(a, b);
    }
}

