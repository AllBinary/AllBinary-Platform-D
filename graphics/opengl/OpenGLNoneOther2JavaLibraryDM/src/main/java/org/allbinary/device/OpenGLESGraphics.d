// Generated Code Do Not Modify
module org_allbinary_device_OpenGLESGraphics;

import jall;
static import javax_microedition_khronos_opengles_GL;
static import javax_microedition_khronos_opengles_GL10;
static import javax_microedition_lcdui_Font;
static import javax_microedition_lcdui_Graphics;
static import org_allbinary_graphics_font_FontDebugBase;
static import org_allbinary_image_opengles_OpenGLSurfaceChangedInterface;
static import org_allbinary_string_CommonStrings;
static import org_allbinary_device_GraphicsInterface;
static import org_allbinary_device_NullGL10;

class OpenGLESGraphics : javax_microedition_lcdui_Graphics.Graphics, org_allbinary_image_opengles_OpenGLSurfaceChangedInterface.OpenGLSurfaceChangedInterface, org_allbinary_device_GraphicsInterface.GraphicsInterface
{
    alias GL = javax_microedition_khronos_opengles_GL.GL;
    alias GL10 = javax_microedition_khronos_opengles_GL10.GL10;
    alias Font = javax_microedition_lcdui_Font.Font;
    alias Graphics = javax_microedition_lcdui_Graphics.Graphics;
    alias FontDebugBase = org_allbinary_graphics_font_FontDebugBase.FontDebugBase;
    alias OpenGLSurfaceChangedInterface = org_allbinary_image_opengles_OpenGLSurfaceChangedInterface.OpenGLSurfaceChangedInterface;
    alias CommonStrings = org_allbinary_string_CommonStrings.CommonStrings;
    alias GraphicsInterface = org_allbinary_device_GraphicsInterface.GraphicsInterface;
    alias NullGL10 = org_allbinary_device_NullGL10.NullGL10;
    CommonStrings commonStrings;
    GL10 gl;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_OpenGLESGraphics()
{
    this.commonStrings = CommonStrings.getInstance();
    this.gl = NullGL10.NULL_GL10;
}
    

    this()
    {
        this.jfields_OpenGLESGraphics();
    }
    

    void updateGL(GL gl)
    {
    }
    

    void set(GL gl)
    {
    }
    

    void init_()
    {
    }
    

    void update()
    {
    }
    

    void setOrthoginalMode()
    {
    }
    

    void setCameraMode()
    {
    }
    

    GL10 getGl10()
    {
        return this.gl;
    }
    

    void setFontDebug(Font font, FontDebugBase fontDebug)
    {
        throw jthrowable(new JRuntimeException());
    }
}

