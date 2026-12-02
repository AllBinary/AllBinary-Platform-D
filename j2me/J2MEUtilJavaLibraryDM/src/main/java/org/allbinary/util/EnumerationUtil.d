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
module org_allbinary_util_EnumerationUtil;

import jall;
static import java_util_Enumeration;
static import org_allbinary_util_BasicArrayListD;
static import org_allbinary_util_BasicArrayList;

//ArkTs does not have this. So this is for the ArkTs build.
class EnumerationUtil : JObjectBase
{
    alias Enumeration = java_util_Enumeration.Enumeration;
    alias BasicArrayListD = org_allbinary_util_BasicArrayListD.BasicArrayListD;
    alias BasicArrayList = org_allbinary_util_BasicArrayList.BasicArrayList;
    private static __gshared EnumerationUtil jcell_instance;
    private static ref EnumerationUtil instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new EnumerationUtil();
}
    

    static EnumerationUtil getInstance()
    {
        return EnumerationUtil.instance;
    }
    

    bool hasMoreElements(Enumeration enumeration)
    {
        return enumeration.hasMoreElements();
    }
    

    JObject nextElement(Enumeration enumeration)
    {
        return jbox(enumeration.nextElement());
    }
    

    JObject[] getAsArray(Enumeration enumeration)
    {
        BasicArrayList basicArrayList = new BasicArrayListD();
        while (this.hasMoreElements(enumeration)) {
            basicArrayList.add(this.nextElement(enumeration));
        }
        return basicArrayList.toArray();
    }
}

