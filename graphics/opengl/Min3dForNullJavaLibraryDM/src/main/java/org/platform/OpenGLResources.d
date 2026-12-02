// Generated Code Do Not Modify
module org_platform_OpenGLResources;

import jall;
static import java_io_InputStream;

class OpenGLResources : JObjectBase
{
    alias InputStream = java_io_InputStream.InputStream;
    private static __gshared OpenGLResources jcell_instance;
    private static ref OpenGLResources instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new OpenGLResources();
}
    

    static OpenGLResources getInstance()
    {
        return OpenGLResources.instance;
    }
    

    void init_()
    {
    }
    

    bool isExcluded(string name)
    {
        throw jthrowable(new JRuntimeException());
    }
    

    int getIdentifier(string name, string defType, string defPackage)
    {
        throw jthrowable(new JRuntimeException());
    }
    

    InputStream openRawResource(int id)
    {
        throw jthrowable(new JRuntimeException());
    }
    

    InputStream openRawResourceFromName(string resourceName)
    {
        throw jthrowable(new JRuntimeException());
    }
    

    InputStream getResourceAsStream(string resourceName)
    {
        throw jthrowable(new JRuntimeException());
    }
    

    string getPackageName()
    {
        throw jthrowable(new JRuntimeException());
    }
}

