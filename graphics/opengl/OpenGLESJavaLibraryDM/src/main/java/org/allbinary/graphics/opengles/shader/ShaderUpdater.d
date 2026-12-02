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
module org_allbinary_graphics_opengles_shader_ShaderUpdater;

import jall;
static import javax_microedition_khronos_egl_EGLConfig;
static import javax_microedition_khronos_opengles_GL10;
static import org_allbinary_graphics_opengles_renderer_RendererStrings;
static import org_allbinary_string_CommonStrings;

class ShaderUpdater : JObjectBase
{
    alias EGLConfig = javax_microedition_khronos_egl_EGLConfig.EGLConfig;
    alias GL10 = javax_microedition_khronos_opengles_GL10.GL10;
    alias RendererStrings = org_allbinary_graphics_opengles_renderer_RendererStrings.RendererStrings;
    alias CommonStrings = org_allbinary_string_CommonStrings.CommonStrings;
    CommonStrings commonStrings;
    RendererStrings rendererStrings;
    private static __gshared ShaderUpdater jcell_instance;
    private static ref ShaderUpdater instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new ShaderUpdater();
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_ShaderUpdater()
{
    this.commonStrings = CommonStrings.getInstance();
    this.rendererStrings = RendererStrings.getInstance();
}

this()
{
    this.jfields_ShaderUpdater();
}
    

    static ShaderUpdater getInstance()
    {
        return ShaderUpdater.instance;
    }
    

    void onSurfaceCreated(GL10 gl, EGLConfig eglConfig)
    {
    }
}

