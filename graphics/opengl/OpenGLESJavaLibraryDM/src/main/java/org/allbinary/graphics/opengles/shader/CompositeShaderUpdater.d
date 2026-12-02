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
module org_allbinary_graphics_opengles_shader_CompositeShaderUpdater;

import jall;
static import javax_microedition_khronos_egl_EGLConfig;
static import javax_microedition_khronos_opengles_GL10;
static import org_allbinary_logic_NullUtil;
static import org_allbinary_logic_string_StringUtil;
static import org_allbinary_string_CommonSeps;
static import org_allbinary_graphics_opengles_shader_ShaderUpdater;
static import org_allbinary_graphics_opengles_shader_ShaderStrings;

class CompositeShaderUpdater : org_allbinary_graphics_opengles_shader_ShaderUpdater.ShaderUpdater
{
    alias EGLConfig = javax_microedition_khronos_egl_EGLConfig.EGLConfig;
    alias GL10 = javax_microedition_khronos_opengles_GL10.GL10;
    alias NullUtil = org_allbinary_logic_NullUtil.NullUtil;
    alias StringUtil = org_allbinary_logic_string_StringUtil.StringUtil;
    alias CommonSeps = org_allbinary_string_CommonSeps.CommonSeps;
    alias ShaderUpdater = org_allbinary_graphics_opengles_shader_ShaderUpdater.ShaderUpdater;
    alias ShaderStrings = org_allbinary_graphics_opengles_shader_ShaderStrings.ShaderStrings;
    CommonSeps commonSeps;
    ShaderStrings shaderStrings;
    int[] uniformBlockHandleArray;
    string[] uniformBlockArray;
    int[] uniformHandleArray;
    string[] uniformArray;
    int[] attributeHandleArray;
    string[] attributeArray;
    private static __gshared CompositeShaderUpdater jcell_instanceC;
    private static ref CompositeShaderUpdater instanceC() { jclinit(); return jcell_instanceC; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instanceC = new CompositeShaderUpdater(StringUtil.getInstance().getArrayInstance(), StringUtil.getInstance().getArrayInstance(), StringUtil.getInstance().getArrayInstance(), NullUtil.getInstance().NULL_INT_ARRAY);
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_CompositeShaderUpdater()
{
    this.commonSeps = CommonSeps.getInstance();
    this.shaderStrings = ShaderStrings.getInstance();
}
    static if (__traits(hasMember, org_allbinary_graphics_opengles_shader_ShaderUpdater.ShaderUpdater, "getInstance") && __traits(getOverloads, org_allbinary_graphics_opengles_shader_ShaderUpdater.ShaderUpdater, "getInstance").length > 0) alias getInstance = org_allbinary_graphics_opengles_shader_ShaderUpdater.ShaderUpdater.getInstance;
    static if (__traits(hasMember, org_allbinary_graphics_opengles_shader_ShaderUpdater.ShaderUpdater, "onSurfaceCreated") && __traits(getOverloads, org_allbinary_graphics_opengles_shader_ShaderUpdater.ShaderUpdater, "onSurfaceCreated").length > 0) alias onSurfaceCreated = org_allbinary_graphics_opengles_shader_ShaderUpdater.ShaderUpdater.onSurfaceCreated;
    

    static CompositeShaderUpdater getInstance()
    {
        return CompositeShaderUpdater.instanceC;
    }
    

    this(string[] uniformBlockArray, string[] uniformArray, string[] attributeArray, int[] attributeHandleArray)
    {
        this.jfields_CompositeShaderUpdater();
        this.uniformBlockArray = uniformBlockArray;
        this.uniformBlockHandleArray = new int[](cast(int) this.uniformBlockArray.length);
        this.uniformArray = uniformArray;
        this.uniformHandleArray = new int[](cast(int) this.uniformArray.length);
        this.attributeArray = attributeArray;
        this.attributeHandleArray = attributeHandleArray;
    }
    

    void onSurfaceCreated(GL10 gl, EGLConfig eglConfig, int programHandle)
    {
    }
    

    void onSurfaceDestroyed(GL10 gl)
    {
    }
}

