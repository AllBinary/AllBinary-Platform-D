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
module org_allbinary_graphics_opengles_shader_SimpleShaderInitializer;

import jall;
static import org_allbinary_graphics_opengles_shader_ShaderInitializer;

class SimpleShaderInitializer : org_allbinary_graphics_opengles_shader_ShaderInitializer.ShaderInitializer
{
    alias ShaderInitializer = org_allbinary_graphics_opengles_shader_ShaderInitializer.ShaderInitializer;
    private static __gshared SimpleShaderInitializer jcell_instanceC;
    private static ref SimpleShaderInitializer instanceC() { jclinit(); return jcell_instanceC; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instanceC = new SimpleShaderInitializer();
}
    static if (__traits(hasMember, org_allbinary_graphics_opengles_shader_ShaderInitializer.ShaderInitializer, "getInstance") && __traits(getOverloads, org_allbinary_graphics_opengles_shader_ShaderInitializer.ShaderInitializer, "getInstance").length > 0) alias getInstance = org_allbinary_graphics_opengles_shader_ShaderInitializer.ShaderInitializer.getInstance;
    

    static SimpleShaderInitializer getInstance()
    {
        return SimpleShaderInitializer.instanceC;
    }
}

