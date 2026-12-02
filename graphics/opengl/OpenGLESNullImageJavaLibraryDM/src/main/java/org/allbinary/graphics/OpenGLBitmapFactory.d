// Generated Code Do Not Modify
module org_allbinary_graphics_OpenGLBitmapFactory;

import jall;
static import java_io_IOException;
static import java_io_InputStream;
static import javax_microedition_lcdui_Image;
static import org_allbinary_logic_NullUtil;
static import org_allbinary_platform_graphics_PlatformBitmapBase;
static import org_allbinary_platform_graphics_PlatformBitmapBaseFactory;
static import org_allbinary_graphics_OpenGLBitmapConfig;
static import org_allbinary_graphics_OpenGLBitmap;

class OpenGLBitmapFactory : org_allbinary_platform_graphics_PlatformBitmapBaseFactory.PlatformBitmapBaseFactory
{
    alias JIOException = java_io_IOException.JIOException;
    alias InputStream = java_io_InputStream.InputStream;
    alias Image = javax_microedition_lcdui_Image.Image;
    alias NullUtil = org_allbinary_logic_NullUtil.NullUtil;
    alias PlatformBitmapBase = org_allbinary_platform_graphics_PlatformBitmapBase.PlatformBitmapBase;
    alias PlatformBitmapBaseFactory = org_allbinary_platform_graphics_PlatformBitmapBaseFactory.PlatformBitmapBaseFactory;
    alias OpenGLBitmapConfig = org_allbinary_graphics_OpenGLBitmapConfig.OpenGLBitmapConfig;
    alias OpenGLBitmap = org_allbinary_graphics_OpenGLBitmap.OpenGLBitmap;
    OpenGLBitmapConfig ARGB_8888;
    private static __gshared OpenGLBitmapFactory jcell_instance;
    private static ref OpenGLBitmapFactory instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new OpenGLBitmapFactory();
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_OpenGLBitmapFactory()
{
    this.ARGB_8888 = new OpenGLBitmapConfig(NullUtil.getInstance().NULL_OBJECT);
}

this()
{
    this.jfields_OpenGLBitmapFactory();
}
    static if (__traits(hasMember, org_allbinary_platform_graphics_PlatformBitmapBaseFactory.PlatformBitmapBaseFactory, "createBitmap") && __traits(getOverloads, org_allbinary_platform_graphics_PlatformBitmapBaseFactory.PlatformBitmapBaseFactory, "createBitmap").length > 0) alias createBitmap = org_allbinary_platform_graphics_PlatformBitmapBaseFactory.PlatformBitmapBaseFactory.createBitmap;
    

    static OpenGLBitmapFactory getInstance()
    {
        return OpenGLBitmapFactory.instance;
    }
    

    OpenGLBitmap createBitmap(int width, int height, OpenGLBitmapConfig config)
    {
        return new OpenGLBitmap(NullUtil.getInstance().NULL_OBJECT);
    }
    

    OpenGLBitmap decodeStream(InputStream inputStream)
    {
        return new OpenGLBitmap(NullUtil.getInstance().NULL_OBJECT);
    }
    

    override PlatformBitmapBase createBitmap(Image image)
    {
        return new OpenGLBitmap(NullUtil.getInstance().NULL_OBJECT);
    }
}

