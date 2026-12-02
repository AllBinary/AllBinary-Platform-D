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
module org_allbinary_graphics_opengles_shader_UniformCameraPositionOpenGLProcessor;

import jall;
static import javax_microedition_khronos_opengles_GL10;
static import org_allbinary_graphics_opengles_shader_OpenGLObject3dProcessor;
static import org_allbinary_graphics_opengles_shader_ShaderComposite;

class UniformCameraPositionOpenGLProcessor : org_allbinary_graphics_opengles_shader_OpenGLObject3dProcessor.OpenGLObject3dProcessor
{
    alias GL10 = javax_microedition_khronos_opengles_GL10.GL10;
    alias OpenGLObject3dProcessor = org_allbinary_graphics_opengles_shader_OpenGLObject3dProcessor.OpenGLObject3dProcessor;
    alias ShaderComposite = org_allbinary_graphics_opengles_shader_ShaderComposite.ShaderComposite;
    static if (__traits(hasMember, org_allbinary_graphics_opengles_shader_OpenGLObject3dProcessor.OpenGLObject3dProcessor, "process") && __traits(getOverloads, org_allbinary_graphics_opengles_shader_OpenGLObject3dProcessor.OpenGLObject3dProcessor, "process").length > 0) alias process = org_allbinary_graphics_opengles_shader_OpenGLObject3dProcessor.OpenGLObject3dProcessor.process;
    

    this(ShaderComposite shaderComposite, int handleIndex)
    {
    }
    

    override void process(GL10 gl, JObject anyType)
    {
    }
}

