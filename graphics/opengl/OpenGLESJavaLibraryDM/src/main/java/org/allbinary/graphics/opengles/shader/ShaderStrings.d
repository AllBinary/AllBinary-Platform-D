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
module org_allbinary_graphics_opengles_shader_ShaderStrings;

import jall;

class ShaderStrings : JObjectBase
{
    string NO_PROGRAM_HANDLE = "No program handle";
    string UNIFORM_BLOCK_HANDLE = "Uniform Block Handle: ";
    string UNIFORM_HANDLE = "Uniform Handle: ";
    string UNIFORM_ATTRIBUTE_HANDLE = "Uniform Attribute Handle: ";
    private static __gshared ShaderStrings jcell_instance;
    private static ref ShaderStrings instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new ShaderStrings();
}
    

    static ShaderStrings getInstance()
    {
        return ShaderStrings.instance;
    }
}

