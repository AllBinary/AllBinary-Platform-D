// Generated Code Do Not Modify
module org_platform_opengl_OpenGLGLUUtils;

import jall;
static import java_nio_ByteBuffer;
static import javax_microedition_khronos_opengles_GL10;
static import org_allbinary_graphics_OpenGLBitmap;
static import org_allbinary_image_opengles_OpenGLESImage;

class OpenGLGLUUtils : JObjectBase
{
    alias ByteBuffer = java_nio_ByteBuffer.ByteBuffer;
    alias GL10 = javax_microedition_khronos_opengles_GL10.GL10;
    alias OpenGLBitmap = org_allbinary_graphics_OpenGLBitmap.OpenGLBitmap;
    alias OpenGLESImage = org_allbinary_image_opengles_OpenGLESImage.OpenGLESImage;
    private static __gshared OpenGLGLUUtils jcell_instance;
    private static ref OpenGLGLUUtils instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new OpenGLGLUUtils();
}
    

    static OpenGLGLUUtils getInstance()
    {
        return OpenGLGLUUtils.instance;
    }
    

    ByteBuffer makeByteBuffer(OpenGLBitmap bmp, bool flip)
    {
        throw jthrowable(new JRuntimeException());
    }
    

    void texImage2D(GL10 gl, string glVersion, int target, int level, bool generateMipMap, OpenGLESImage openGLESImage, int border, bool flip)
    {
        throw jthrowable(new JRuntimeException());
    }
    

    void texImage2D(GL10 gl, string glVersion, int target, int level, bool generateMipMap, OpenGLBitmap bitmap, int border, bool flip)
    {
        throw jthrowable(new JRuntimeException());
    }
}

