/*
 *
 * AllBinary Open License Version 1
 * Copyright (c) 2011 AllBinary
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
module org_allbinary_graphics_opengles_OpenGLFeatureFactory;

import jall;
static import org_allbinary_graphics_opengles_OpenGLFeature;

class OpenGLFeatureFactory : JObjectBase
{
    alias OpenGLFeature = org_allbinary_graphics_opengles_OpenGLFeature.OpenGLFeature;
    OpenGLFeature OPENGL_OPTIONS;
    OpenGLFeature OPENGL;
    OpenGLFeature OPENGL_SURFACE_VIEW;
    OpenGLFeature OPENGL_2D;
    OpenGLFeature OPENGL_3D;
    OpenGLFeature OPENGL_2D_AND_3D;
    OpenGLFeature OPENGL_AUTO_SELECT;
    OpenGLFeature OPENGL_MINIMUM;
    OpenGLFeature OPENGL_AS_GAME_THREAD;
    OpenGLFeature OPENGL_AND_GAME_HAVE_DIFFERENT_THREADS;
    OpenGLFeature IMAGE_COLOR_DEPTH_4444;
    OpenGLFeature IMAGE_COLOR_DEPTH_8888;
    OpenGLFeature IMAGE_COLOR_DEPTH_565;
    OpenGLFeature OPENGL_COLOR_DEPTH_4444;
    OpenGLFeature OPENGL_COLOR_DEPTH_8888;
    OpenGLFeature OPENGL_COLOR_DEPTH_565;
    OpenGLFeature OPENGL_DRAW_TEXTURE;
    OpenGLFeature OPENGL_VERTEX_BUFFER_OBJECT;
    OpenGLFeature OPENGL_SIMPLE_OBJECT3D_PROCESSOR;
    OpenGLFeature OPENGL_COMPLEX_OBJECT3D_PROCESSOR;
    OpenGLFeature OPENGL_SIMPLE_TEXTURE_PROCESSOR;
    OpenGLFeature OPENGL_COMPLEX_TEXTURE_PROCESSOR;
    private static __gshared OpenGLFeatureFactory jcell_instance;
    private static ref OpenGLFeatureFactory instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new OpenGLFeatureFactory();
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_OpenGLFeatureFactory()
{
    this.OPENGL_OPTIONS = new OpenGLFeature("OpenGL Options");
    this.OPENGL = new OpenGLFeature("OpenGL");
    this.OPENGL_SURFACE_VIEW = new OpenGLFeature("GLSurfaceView");
    this.OPENGL_2D = new OpenGLFeature("OpenGL 2D");
    this.OPENGL_3D = new OpenGLFeature("OpenGL 3D");
    this.OPENGL_2D_AND_3D = new OpenGLFeature("OpenGL 2D/3D");
    this.OPENGL_AUTO_SELECT = new OpenGLFeature("Auto Select");
    this.OPENGL_MINIMUM = new OpenGLFeature("Minimum");
    this.OPENGL_AS_GAME_THREAD = new OpenGLFeature("As game thread");
    this.OPENGL_AND_GAME_HAVE_DIFFERENT_THREADS = new OpenGLFeature("As different threads");
    this.IMAGE_COLOR_DEPTH_4444 = new OpenGLFeature("4444");
    this.IMAGE_COLOR_DEPTH_8888 = new OpenGLFeature("8888");
    this.IMAGE_COLOR_DEPTH_565 = new OpenGLFeature("565");
    this.OPENGL_COLOR_DEPTH_4444 = new OpenGLFeature("4444");
    this.OPENGL_COLOR_DEPTH_8888 = new OpenGLFeature("8888");
    this.OPENGL_COLOR_DEPTH_565 = new OpenGLFeature("565");
    this.OPENGL_DRAW_TEXTURE = new OpenGLFeature("GL_OES_draw_texture");
    this.OPENGL_VERTEX_BUFFER_OBJECT = new OpenGLFeature("vertex_buffer_object");
    this.OPENGL_SIMPLE_OBJECT3D_PROCESSOR = new OpenGLFeature("Simple Object3d Processor");
    this.OPENGL_COMPLEX_OBJECT3D_PROCESSOR = new OpenGLFeature("Complex Object3d Processor");
    this.OPENGL_SIMPLE_TEXTURE_PROCESSOR = new OpenGLFeature("Simple Texture Processor");
    this.OPENGL_COMPLEX_TEXTURE_PROCESSOR = new OpenGLFeature("Complex Texture Processor");
}
    

    static OpenGLFeatureFactory getInstance()
    {
        return OpenGLFeatureFactory.instance;
    }
    

    this()
    {
        this.jfields_OpenGLFeatureFactory();
    }
}

