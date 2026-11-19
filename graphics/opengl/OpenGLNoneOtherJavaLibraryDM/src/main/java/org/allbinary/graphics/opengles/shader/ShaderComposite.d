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
module org_allbinary_graphics_opengles_shader_ShaderComposite;

import jall;
static import javax_microedition_khronos_opengles_GL10;
static import org_allbinary_graphics_opengles_NullOpenGLProcessorFactory;
static import org_allbinary_graphics_opengles_OpenGLProcessor;
static import org_allbinary_logic_string_StringUtil;
static import org_allbinary_graphics_opengles_shader_Shader;
static import org_allbinary_graphics_opengles_shader_ShaderInitializer;
static import org_allbinary_graphics_opengles_shader_CompositeShaderUpdater;
static import org_allbinary_graphics_opengles_shader_ModelViewProjection;
static import org_allbinary_graphics_opengles_shader_NullOpenGLTextureProcessor;
static import org_allbinary_graphics_opengles_shader_OpenGLObject3dProcessor;

class ShaderComposite : JObjectBase
{
    alias GL10 = javax_microedition_khronos_opengles_GL10.GL10;
    alias NullOpenGLProcessorFactory = org_allbinary_graphics_opengles_NullOpenGLProcessorFactory.NullOpenGLProcessorFactory;
    alias OpenGLProcessor = org_allbinary_graphics_opengles_OpenGLProcessor.OpenGLProcessor;
    alias StringUtil = org_allbinary_logic_string_StringUtil.StringUtil;
    alias Shader = org_allbinary_graphics_opengles_shader_Shader.Shader;
    alias ShaderInitializer = org_allbinary_graphics_opengles_shader_ShaderInitializer.ShaderInitializer;
    alias CompositeShaderUpdater = org_allbinary_graphics_opengles_shader_CompositeShaderUpdater.CompositeShaderUpdater;
    alias ModelViewProjection = org_allbinary_graphics_opengles_shader_ModelViewProjection.ModelViewProjection;
    alias NullOpenGLTextureProcessor = org_allbinary_graphics_opengles_shader_NullOpenGLTextureProcessor.NullOpenGLTextureProcessor;
    alias OpenGLObject3dProcessor = org_allbinary_graphics_opengles_shader_OpenGLObject3dProcessor.OpenGLObject3dProcessor;
    OpenGLProcessor disableProgramShaderOpenGLProcessor;
    string requiresOpenGLVersion;
    Shader[] shaderArray;
    ShaderInitializer shaderInitializer;
    CompositeShaderUpdater compositeShaderUpdater;
    ModelViewProjection modelViewProjection;
    OpenGLProcessor colorOpenGLProcessor;
    OpenGLProcessor vertexOpenGLProcessor;
    OpenGLProcessor useProgramShaderOpenGLProcessor;
    OpenGLProcessor shaderMatrixOpenGLProcessor;
    OpenGLProcessor colorEnableVertexAttribArrayOpenGLProcessor;
    OpenGLProcessor normalEnableVertexAttribArrayOpenGLProcessor;
    OpenGLProcessor vertexEnableVertexAttribArrayOpenGLProcessor;
    OpenGLProcessor textureEnableVertexAttribArrayOpenGLProcessor;
    OpenGLProcessor colorDisableVertexAttribArrayOpenGLProcessor;
    OpenGLProcessor normalDisableVertexAttribArrayOpenGLProcessor;
    OpenGLProcessor vertexDisableVertexAttribArrayOpenGLProcessor;
    OpenGLProcessor textureDisableVertexAttribArrayOpenGLProcessor;
    OpenGLObject3dProcessor uniformLightPositionOpenGLProcessor;
    OpenGLObject3dProcessor uniformLightColorOpenGLProcessor;
    OpenGLObject3dProcessor uniformCameraPositionOpenGLProcessor;
    OpenGLObject3dProcessor uniformTextureUnitOpenGLProcessor;
    int programHandle;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_ShaderComposite()
{
    this.useProgramShaderOpenGLProcessor = NullOpenGLProcessorFactory.getInstance();
    this.shaderMatrixOpenGLProcessor = NullOpenGLProcessorFactory.getInstance();
    this.colorEnableVertexAttribArrayOpenGLProcessor = NullOpenGLProcessorFactory.getInstance();
    this.normalEnableVertexAttribArrayOpenGLProcessor = NullOpenGLProcessorFactory.getInstance();
    this.vertexEnableVertexAttribArrayOpenGLProcessor = NullOpenGLProcessorFactory.getInstance();
    this.textureEnableVertexAttribArrayOpenGLProcessor = NullOpenGLProcessorFactory.getInstance();
    this.colorDisableVertexAttribArrayOpenGLProcessor = NullOpenGLProcessorFactory.getInstance();
    this.normalDisableVertexAttribArrayOpenGLProcessor = NullOpenGLProcessorFactory.getInstance();
    this.vertexDisableVertexAttribArrayOpenGLProcessor = NullOpenGLProcessorFactory.getInstance();
    this.textureDisableVertexAttribArrayOpenGLProcessor = NullOpenGLProcessorFactory.getInstance();
    this.uniformLightPositionOpenGLProcessor = NullOpenGLTextureProcessor.getInstance();
    this.uniformLightColorOpenGLProcessor = NullOpenGLTextureProcessor.getInstance();
    this.uniformCameraPositionOpenGLProcessor = NullOpenGLTextureProcessor.getInstance();
    this.uniformTextureUnitOpenGLProcessor = NullOpenGLTextureProcessor.getInstance();
}
    

    this(string requiresOpenGLVersion, Shader[] shaderArray, CompositeShaderUpdater compositeShaderUpdater, ShaderInitializer shaderInitializer, ModelViewProjection modelViewProjection, OpenGLProcessor colorOpenGLProcessor, OpenGLProcessor vertexOpenGLProcessor, OpenGLProcessor disableProgramShaderOpenGLProcessor)
    {
        this.jfields_ShaderComposite();
        this.requiresOpenGLVersion = requiresOpenGLVersion;
        this.shaderArray = shaderArray;
        this.shaderInitializer = shaderInitializer;
        this.compositeShaderUpdater = compositeShaderUpdater;
        this.modelViewProjection = modelViewProjection;
        this.colorOpenGLProcessor = colorOpenGLProcessor;
        this.vertexOpenGLProcessor = vertexOpenGLProcessor;
        this.disableProgramShaderOpenGLProcessor = disableProgramShaderOpenGLProcessor;
    }
    

    void init_(GL10 gl)
    {
        this.programHandle = this.shaderInitializer.init_(gl, this.shaderArray, StringUtil.getInstance().getArrayInstance());
    }
}

