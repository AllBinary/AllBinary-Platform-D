// Generated Code Do Not Modify
module org_allbinary_graphics_OpenGLBitmap;

import jall;
static import org_allbinary_platform_graphics_PlatformBitmapBase;

class OpenGLBitmap : org_allbinary_platform_graphics_PlatformBitmapBase.PlatformBitmapBase
{
    alias PlatformBitmapBase = org_allbinary_platform_graphics_PlatformBitmapBase.PlatformBitmapBase;
    JObject bitmap;
    

    this(JObject bitmap)
    {
        this.bitmap = bitmap;
    }
    

    void getPixels(int[] pixels, int offset, int stride, int x, int y, int width, int height)
    {
    }
    

    void setPixels(int[] pixels, int offset, int stride, int x, int y, int width, int height)
    {
    }
    

    void recycle()
    {
    }
}

