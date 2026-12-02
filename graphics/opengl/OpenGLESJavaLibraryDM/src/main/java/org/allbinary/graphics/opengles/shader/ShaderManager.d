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
module org_allbinary_graphics_opengles_shader_ShaderManager;

import jall;
static import javax_microedition_khronos_opengles_GL10;
static import org_allbinary_string_CommonStrings;
static import org_allbinary_util_BasicArrayList;

class ShaderManager : JObjectBase
{
    alias GL10 = javax_microedition_khronos_opengles_GL10.GL10;
    alias CommonStrings = org_allbinary_string_CommonStrings.CommonStrings;
    alias BasicArrayList = org_allbinary_util_BasicArrayList.BasicArrayList;
    CommonStrings commonStrings;
    string LOAD_SHADER = "loadShader";
    string __VERSION___ = "__VERSION__";
    int GL_VERTEX_SHADER;
    int GL_FRAGMENT_SHADER;
    private static __gshared ShaderManager jcell_instance;
    private static ref ShaderManager instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new ShaderManager(-1, -1);
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_ShaderManager()
{
    this.commonStrings = CommonStrings.getInstance();
}
    

    static ShaderManager getInstance()
    {
        return ShaderManager.instance;
    }
    

    this(int GL_VERTEX_SHADER, int GL_FRAGMENT_SHADER)
    {
        this.jfields_ShaderManager();
        this.GL_VERTEX_SHADER = GL_VERTEX_SHADER;
        this.GL_FRAGMENT_SHADER = GL_FRAGMENT_SHADER;
    }
    

    int load(GL10 gl, string resource, string[] shaderAsStringArray, int shaderType)
    {
        return -1;
    }
    

    int loadShader(GL10 gl, string resource, BasicArrayList stringList, int shaderType)
    {
        return -1;
    }
}

