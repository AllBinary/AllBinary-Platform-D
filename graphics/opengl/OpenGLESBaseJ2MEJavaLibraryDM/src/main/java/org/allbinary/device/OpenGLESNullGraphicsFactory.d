// Generated Code Do Not Modify
module org_allbinary_device_OpenGLESNullGraphicsFactory;

import jall;
static import org_allbinary_device_OpenGLESGraphics;

class OpenGLESNullGraphicsFactory : JObjectBase
{
    alias OpenGLESGraphics = org_allbinary_device_OpenGLESGraphics.OpenGLESGraphics;
    private static __gshared OpenGLESGraphics jcell_instance;
    private static ref OpenGLESGraphics instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new OpenGLESGraphics();
}
    

    static OpenGLESGraphics getInstance()
    {
        return OpenGLESNullGraphicsFactory.instance;
    }
}

