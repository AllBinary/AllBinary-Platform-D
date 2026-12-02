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
static import javax_microedition_lcdui_Displayable;
static import javax_microedition_lcdui_Form;
static import javax_microedition_rms_InvalidRecordIDException;
static import javax_microedition_rms_RecordStore;
static import javax_microedition_rms_RecordStoreException;
static import javax_microedition_rms_RecordStoreNotOpenException;
static import org_allbinary_logic_NullUtil;

//J2SE
class TsUtil : JObjectBase
{
    alias Displayable = javax_microedition_lcdui_Displayable.Displayable;
    alias Form = javax_microedition_lcdui_Form.Form;
    alias InvalidRecordIDException = javax_microedition_rms_InvalidRecordIDException.InvalidRecordIDException;
    alias RecordStore = javax_microedition_rms_RecordStore.RecordStore;
    alias RecordStoreException = javax_microedition_rms_RecordStoreException.RecordStoreException;
    alias RecordStoreNotOpenException = javax_microedition_rms_RecordStoreNotOpenException.RecordStoreNotOpenException;
    alias NullUtil = org_allbinary_logic_NullUtil.NullUtil;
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
    

    byte[] getRecord(JObject anyType, int recordId)
    {
        RecordStore recordStore = jcast!(RecordStore)(anyType);
        byte[] data;
        {
            data = new byte[](recordStore.getRecordSize(recordId));
            recordStore.getRecord(recordId, data, 0);
        }
        return (cast(int) data.length < 1 ? NullUtil.getInstance().NULL_BYTE_ARRAY : data);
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
    

    ClassLoader getClassClassLoader(JObject anyType)
    {
        return ClassLoader.getSystemClassLoader();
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
    

    bool isItemListener(Displayable owner)
    {
        if ((jcast!(Form)(owner) !is null)) {
            return true;
        } else {
            return false;
        }
        return false;
    }
    

    void gc()
    {
        System.gc();
    }
}

