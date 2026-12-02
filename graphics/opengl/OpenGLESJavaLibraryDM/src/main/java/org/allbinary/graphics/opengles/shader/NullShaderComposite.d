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
module org_allbinary_graphics_opengles_shader_NullShaderComposite;

import jall;
static import javax_microedition_khronos_opengles_GL10;
static import org_allbinary_graphics_opengles_NullOpenGLProcessorFactory;
static import org_allbinary_graphics_opengles_OpenGLCapabilities;
static import org_allbinary_graphics_opengles_OpenGLProcessor;
static import org_allbinary_graphics_opengles_shader_ShaderComposite;
static import org_allbinary_graphics_opengles_shader_Shader;
static import org_allbinary_graphics_opengles_shader_CompositeShaderUpdater;
static import org_allbinary_graphics_opengles_shader_ShaderInitializer;
static import org_allbinary_graphics_opengles_shader_ModelViewProjection;

class NullShaderComposite : org_allbinary_graphics_opengles_shader_ShaderComposite.ShaderComposite
{
    alias GL10 = javax_microedition_khronos_opengles_GL10.GL10;
    alias NullOpenGLProcessorFactory = org_allbinary_graphics_opengles_NullOpenGLProcessorFactory.NullOpenGLProcessorFactory;
    alias OpenGLCapabilities = org_allbinary_graphics_opengles_OpenGLCapabilities.OpenGLCapabilities;
    alias OpenGLProcessor = org_allbinary_graphics_opengles_OpenGLProcessor.OpenGLProcessor;
    alias ShaderComposite = org_allbinary_graphics_opengles_shader_ShaderComposite.ShaderComposite;
    alias Shader = org_allbinary_graphics_opengles_shader_Shader.Shader;
    alias CompositeShaderUpdater = org_allbinary_graphics_opengles_shader_CompositeShaderUpdater.CompositeShaderUpdater;
    alias ShaderInitializer = org_allbinary_graphics_opengles_shader_ShaderInitializer.ShaderInitializer;
    alias ModelViewProjection = org_allbinary_graphics_opengles_shader_ModelViewProjection.ModelViewProjection;
    private static __gshared NullShaderComposite jcell_instance;
    private static ref NullShaderComposite instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new class(OpenGLCapabilities.getInstance().VERSION_2_0, jtyped(cast(Shader[])[new Shader(), new Shader()]), CompositeShaderUpdater.getInstance(), ShaderInitializer.getInstance(), ModelViewProjection.getInstance(), NullOpenGLProcessorFactory.getInstance(), NullOpenGLProcessorFactory.getInstance(), NullOpenGLProcessorFactory.getInstance()) NullShaderComposite
    {
        this(A...)(A a) { super(a); }

        override void init_(GL10 gl)
        {
        }
    };
}
    

    static ShaderComposite getInstance()
    {
        return NullShaderComposite.instance;
    }
    

    this(string requiresOpenGLVersion, Shader[] shaderArray, CompositeShaderUpdater compositeShaderUpdater, ShaderInitializer shaderInitializer, ModelViewProjection modelViewProjection, OpenGLProcessor colorOpenGLProcessor, OpenGLProcessor vertexOpenGLProcessor, OpenGLProcessor disableProgramShaderOpenGLProcessor)
    {
        super(requiresOpenGLVersion, shaderArray, compositeShaderUpdater, shaderInitializer, modelViewProjection, colorOpenGLProcessor, vertexOpenGLProcessor, disableProgramShaderOpenGLProcessor);
        this.useProgramShaderOpenGLProcessor = NullOpenGLProcessorFactory.getInstance();
    }
}

