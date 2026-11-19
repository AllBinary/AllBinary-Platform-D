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
module org_allbinary_util_HashtableUtil;

import jall;
static import java_util_Enumeration;
static import org_allbinary_util_EnumerationUtil;
static import org_allbinary_util_ABHashtable;
static import org_allbinary_util_BasicArrayListS;
static import org_allbinary_util_BasicArrayList;

class HashtableUtil : JObjectBase
{
    alias Enumeration = java_util_Enumeration.Enumeration;
    alias EnumerationUtil = org_allbinary_util_EnumerationUtil.EnumerationUtil;
    alias ABHashtable = org_allbinary_util_ABHashtable.ABHashtable;
    alias BasicArrayListS = org_allbinary_util_BasicArrayListS.BasicArrayListS;
    alias BasicArrayList = org_allbinary_util_BasicArrayList.BasicArrayList;
    private EnumerationUtil enumerationUtil;
    private static __gshared HashtableUtil jcell_instance;
    private static ref HashtableUtil instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new HashtableUtil();
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_HashtableUtil()
{
    this.enumerationUtil = EnumerationUtil.getInstance();
}

this()
{
    this.jfields_HashtableUtil();
}
    

    static HashtableUtil getInstance()
    {
        return HashtableUtil.instance;
    }
    

    void putAll(ABHashtable fromHashtable, ABHashtable hashtable)
    {
        Enumeration enumeration = fromHashtable.keys();
        JObject keyCanBeNull;
        JObject valueCanBeNull;
        while (this.enumerationUtil.hasMoreElements(enumeration)) {
            keyCanBeNull = this.enumerationUtil.nextElement(enumeration);
            valueCanBeNull = hashtable.get(keyCanBeNull);
            if (valueCanBeNull is null) {
            } else {
                hashtable.put(keyCanBeNull, valueCanBeNull);
            }
        }
    }
    

    JObject[] getKeysAsArray(ABHashtable hashtable)
    {
        JObject[] objectArray = new JObject[](hashtable.size());
        int index = 0;
        Enumeration enumeration = hashtable.keys();
        while (this.enumerationUtil.hasMoreElements(enumeration)) {
            objectArray[index++] = this.enumerationUtil.nextElement(enumeration);
        }
        return objectArray;
    }
    

    BasicArrayList getKeysAsList(ABHashtable hashtable)
    {
        BasicArrayList list = new BasicArrayListS(hashtable.size());
        Enumeration enumeration = hashtable.keys();
        while (this.enumerationUtil.hasMoreElements(enumeration)) {
            list.add(this.enumerationUtil.nextElement(enumeration));
        }
        return list;
    }
}

