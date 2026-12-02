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
module org_allbinary_graphics_opengles_shader_ShaderInitializer;

import jall;
static import javax_microedition_khronos_opengles_GL10;
static import org_allbinary_string_CommonStrings;
static import org_allbinary_graphics_opengles_shader_Shader;

class ShaderInitializer : JObjectBase
{
    alias GL10 = javax_microedition_khronos_opengles_GL10.GL10;
    alias CommonStrings = org_allbinary_string_CommonStrings.CommonStrings;
    alias Shader = org_allbinary_graphics_opengles_shader_Shader.Shader;
    CommonStrings commonStrings;
    private static __gshared ShaderInitializer jcell_instance;
    private static ref ShaderInitializer instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new ShaderInitializer();
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_ShaderInitializer()
{
    this.commonStrings = CommonStrings.getInstance();
}

this()
{
    this.jfields_ShaderInitializer();
}
    

    static ShaderInitializer getInstance()
    {
        return ShaderInitializer.instance;
    }
    

    int init_(GL10 gl, Shader[] shader, string[] attributeArray)
    {
        return -1;
    }
}

