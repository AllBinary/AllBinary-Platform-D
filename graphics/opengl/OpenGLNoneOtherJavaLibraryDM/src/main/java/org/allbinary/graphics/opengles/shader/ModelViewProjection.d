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
module org_allbinary_graphics_opengles_shader_ModelViewProjection;

import jall;
static import org_allbinary_logic_NullUtil;

class ModelViewProjection : JObjectBase
{
    alias NullUtil = org_allbinary_logic_NullUtil.NullUtil;
    private static __gshared ModelViewProjection jcell_instance;
    private static ref ModelViewProjection instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new ModelViewProjection();
}
    

    static ModelViewProjection getInstance()
    {
        return ModelViewProjection.instance;
    }
    

    float[] get()
    {
        return NullUtil.getInstance().NULL_FLOAT_ARRAY;
    }
}

