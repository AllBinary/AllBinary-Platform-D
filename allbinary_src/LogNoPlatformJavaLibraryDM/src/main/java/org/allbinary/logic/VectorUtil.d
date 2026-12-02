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
module org_allbinary_logic_VectorUtil;

import jall;
static import java_util_Vector;

class VectorUtil : JObjectBase
{
    alias Vector = java_util_Vector.Vector;
    private static __gshared VectorUtil jcell_instance;
    private static ref VectorUtil instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new VectorUtil();
}
    

    static VectorUtil getInstance()
    {
        return VectorUtil.instance;
    }
    

    int getSize(JObject anyType)
    {
        Vector vector = jcast!(Vector)(anyType);
        return vector.size();
    }
    

    JObject elementAt(JObject anyType, int index)
    {
        Vector vector = jcast!(Vector)(anyType);
        return jbox(vector.elementAt(index));
    }
}

