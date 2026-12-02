// Generated Code Do Not Modify
module org_platform_graphics_OpenGLImageUtil;

import jall;
static import org_allbinary_image_opengles_OpenGLImageUtilBase;

class OpenGLImageUtil : org_allbinary_image_opengles_OpenGLImageUtilBase.OpenGLImageUtilBase
{
    alias OpenGLImageUtilBase = org_allbinary_image_opengles_OpenGLImageUtilBase.OpenGLImageUtilBase;
    private static __gshared OpenGLImageUtil jcell_instance;
    private static ref OpenGLImageUtil instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new OpenGLImageUtil();
}
    

    static OpenGLImageUtil getInstance()
    {
        return OpenGLImageUtil.instance;
    }
}

