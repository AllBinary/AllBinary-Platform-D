// Generated Code Do Not Modify
module org_allbinary_image_opengles_OpenGLStrings;

import jall;

class OpenGLStrings : JObjectBase
{
    string GL_ERROR_LABEL = "GLError: ";
    string SET = "set(GL10)";
    private static __gshared OpenGLStrings jcell_instance;
    private static ref OpenGLStrings instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new OpenGLStrings();
}
    

    static OpenGLStrings getInstance()
    {
        return OpenGLStrings.instance;
    }
}

