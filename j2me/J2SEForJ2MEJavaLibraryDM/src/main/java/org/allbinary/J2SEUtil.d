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
module org_allbinary_J2SEUtil;

import jall;
static import java_util_HashMap;
static import java_util_Map;
static import java_util_Set;

//J2SEForJ2ME
class J2SEUtil : JObjectBase
{
    alias HashMap = java_util_HashMap.HashMap;
    alias Map = java_util_Map.Map;
    alias Set = java_util_Set.Set;
    private static __gshared J2SEUtil jcell_instance;
    private static ref J2SEUtil instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new J2SEUtil();
}
    

    static J2SEUtil getInstance()
    {
        return J2SEUtil.instance;
    }
    

    JObject[] getHashMapAsArray(HashMap hashMap)
    {
        JObject[] objectArray = hashMap.keySet().toArray();
        return objectArray;
    }
    

    JObject[] getMapAsArray(Map map)
    {
        JObject[] objectArray = map.keySet().toArray();
        return objectArray;
    }
    

    JObject[] getSetAsArray(Set set)
    {
        JObject[] objectArray = set.toArray();
        return objectArray;
    }
}

