// Generated Code Do Not Modify
module org_allbinary_graphics_opengles_NullOpenGLProcessorFactory;

import jall;
static import org_allbinary_graphics_opengles_OpenGLProcessor;

class NullOpenGLProcessorFactory : JObjectBase
{
    alias OpenGLProcessor = org_allbinary_graphics_opengles_OpenGLProcessor.OpenGLProcessor;
    private static __gshared OpenGLProcessor jcell_instance;
    private static ref OpenGLProcessor instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new OpenGLProcessor();
}
    

    static OpenGLProcessor getInstance()
    {
        return NullOpenGLProcessorFactory.instance;
    }
}

