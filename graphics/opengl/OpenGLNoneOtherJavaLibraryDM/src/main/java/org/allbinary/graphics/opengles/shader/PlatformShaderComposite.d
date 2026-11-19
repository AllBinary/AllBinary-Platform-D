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
module org_allbinary_graphics_opengles_shader_PlatformShaderComposite;

import jall;
static import org_allbinary_graphics_opengles_NullOpenGLProcessorFactory;
static import org_allbinary_graphics_opengles_OpenGLProcessor;
static import org_allbinary_graphics_opengles_shader_ShaderComposite;
static import org_allbinary_graphics_opengles_shader_Shader;
static import org_allbinary_graphics_opengles_shader_CompositeShaderUpdater;
static import org_allbinary_graphics_opengles_shader_ShaderInitializer;
static import org_allbinary_graphics_opengles_shader_ModelViewProjection;

class PlatformShaderComposite : org_allbinary_graphics_opengles_shader_ShaderComposite.ShaderComposite
{
    alias NullOpenGLProcessorFactory = org_allbinary_graphics_opengles_NullOpenGLProcessorFactory.NullOpenGLProcessorFactory;
    alias OpenGLProcessor = org_allbinary_graphics_opengles_OpenGLProcessor.OpenGLProcessor;
    alias ShaderComposite = org_allbinary_graphics_opengles_shader_ShaderComposite.ShaderComposite;
    alias Shader = org_allbinary_graphics_opengles_shader_Shader.Shader;
    alias CompositeShaderUpdater = org_allbinary_graphics_opengles_shader_CompositeShaderUpdater.CompositeShaderUpdater;
    alias ShaderInitializer = org_allbinary_graphics_opengles_shader_ShaderInitializer.ShaderInitializer;
    alias ModelViewProjection = org_allbinary_graphics_opengles_shader_ModelViewProjection.ModelViewProjection;
    

    this(string requiresOpenGLVersion, Shader[] shaderArray, CompositeShaderUpdater compositeShaderUpdater, ShaderInitializer shaderInitializer, ModelViewProjection modelViewProjection, OpenGLProcessor colorOpenGLProcessor, OpenGLProcessor vertexOpenGLProcessor)
    {
        super(requiresOpenGLVersion, shaderArray, compositeShaderUpdater, shaderInitializer, modelViewProjection, colorOpenGLProcessor, vertexOpenGLProcessor, NullOpenGLProcessorFactory.getInstance());
    }
}

