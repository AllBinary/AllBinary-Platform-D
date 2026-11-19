// Generated Code Do Not Modify
module org_allbinary_device_OpenGLESGraphicsFactory;

import jall;
static import org_allbinary_device_OpenGLESNullGraphicsFactory;
static import org_allbinary_device_OpenGLESGraphics;

class OpenGLESGraphicsFactory : JObjectBase
{
    alias OpenGLESNullGraphicsFactory = org_allbinary_device_OpenGLESNullGraphicsFactory.OpenGLESNullGraphicsFactory;
    alias OpenGLESGraphics = org_allbinary_device_OpenGLESGraphics.OpenGLESGraphics;
    

    OpenGLESGraphics getOpenGLESGraphicsInstance()
    {
        return OpenGLESNullGraphicsFactory.getInstance();
    }
}

