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
module org_allbinary_graphics_opengles_shader_NullOpenGLTextureProcessor;

import jall;
static import org_allbinary_graphics_opengles_shader_OpenGLObject3dProcessor;

class NullOpenGLTextureProcessor : JObjectBase
{
    alias OpenGLObject3dProcessor = org_allbinary_graphics_opengles_shader_OpenGLObject3dProcessor.OpenGLObject3dProcessor;
    private static __gshared OpenGLObject3dProcessor jcell_instance;
    private static ref OpenGLObject3dProcessor instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new OpenGLObject3dProcessor();
}
    

    static OpenGLObject3dProcessor getInstance()
    {
        return NullOpenGLTextureProcessor.instance;
    }
}

