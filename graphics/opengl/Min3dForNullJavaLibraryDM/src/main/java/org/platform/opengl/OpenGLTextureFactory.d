// Generated Code Do Not Modify
module org_platform_opengl_OpenGLTextureFactory;

import jall;
static import javax_microedition_khronos_opengles_GL10;
static import javax_microedition_lcdui_Image;
static import org_allbinary_platform_opengles_PlatformTextureBaseFactory;
static import org_platform_opengl_OpenGLGLUUtils;

class OpenGLTextureFactory : org_allbinary_platform_opengles_PlatformTextureBaseFactory.PlatformTextureBaseFactory
{
    alias GL10 = javax_microedition_khronos_opengles_GL10.GL10;
    alias Image = javax_microedition_lcdui_Image.Image;
    alias PlatformTextureBaseFactory = org_allbinary_platform_opengles_PlatformTextureBaseFactory.PlatformTextureBaseFactory;
    alias OpenGLGLUUtils = org_platform_opengl_OpenGLGLUUtils.OpenGLGLUUtils;
    private OpenGLGLUUtils gluUtils;
    private static __gshared OpenGLTextureFactory jcell_instance;
    private static ref OpenGLTextureFactory instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new OpenGLTextureFactory();
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_OpenGLTextureFactory()
{
    this.gluUtils = OpenGLGLUUtils.getInstance();
}
    static if (__traits(hasMember, org_allbinary_platform_opengles_PlatformTextureBaseFactory.PlatformTextureBaseFactory, "load") && __traits(getOverloads, org_allbinary_platform_opengles_PlatformTextureBaseFactory.PlatformTextureBaseFactory, "load").length > 0) alias load = org_allbinary_platform_opengles_PlatformTextureBaseFactory.PlatformTextureBaseFactory.load;
    

    static OpenGLTextureFactory getInstance()
    {
        return OpenGLTextureFactory.instance;
    }
    

    this()
    {
        this.jfields_OpenGLTextureFactory();
    }
    

    override void load(GL10 gl, int target, int level, Image image, int border, bool flip)
    {
        throw jthrowable(new JRuntimeException());
    }
}

