// Generated Code Do Not Modify
module org_allbinary_graphics_opengles_OpenGLThreadUtil;

import jall;

class OpenGLThreadUtil : JObjectBase
{
    private static __gshared OpenGLThreadUtil jcell_instance;
    private static ref OpenGLThreadUtil instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new OpenGLThreadUtil();
}
    

    static OpenGLThreadUtil getInstance()
    {
        return OpenGLThreadUtil.instance;
    }
    

    void set(JObject glSurfaceView)
    {
    }
    

    void onPause()
    {
    }
    

    void onResume()
    {
    }
}

