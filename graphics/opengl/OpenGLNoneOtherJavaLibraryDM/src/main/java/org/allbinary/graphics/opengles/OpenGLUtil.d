// Generated Code Do Not Modify
module org_allbinary_graphics_opengles_OpenGLUtil;

import jall;
static import javax_microedition_lcdui_Image;

class OpenGLUtil : JObjectBase
{
    alias Image = javax_microedition_lcdui_Image.Image;
    private static __gshared OpenGLUtil jcell_instance;
    private static ref OpenGLUtil instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new OpenGLUtil();
}
    

    static OpenGLUtil getInstance()
    {
        return OpenGLUtil.instance;
    }
    

    Image addImage(Image image)
    {
        return image;
    }
    

    void clear()
    {
    }
    

    void addRunnable(Runnable runnable)
    {
    }
}

