// Generated Code Do Not Modify
module org_platform_opengl_OpenGLGLU;

import jall;
static import javax_microedition_khronos_opengles_GL10;

class OpenGLGLU : JObjectBase
{
    alias GL10 = javax_microedition_khronos_opengles_GL10.GL10;
    private static __gshared OpenGLGLU jcell_instance;
    private static ref OpenGLGLU instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new OpenGLGLU();
}
    

    static OpenGLGLU getInstance()
    {
        return OpenGLGLU.instance;
    }
    

    void gluLookAt(GL10 gl, float eyeX, float eyeY, float eyeZ, float centerX, float centerY, float centerZ, float upX, float upY, float upZ)
    {
        throw jthrowable(new JRuntimeException());
    }
    

    int gluProject(GL10 gl, float objX, float objY, float objZ, float[] model, int modelOffset, float[] project, int projectOffset, int[] view, int viewOffset, float[] win, int winOffset)
    {
        throw jthrowable(new JRuntimeException());
    }
    

    int gluUnProject(GL10 gl, float winX, float winY, float winZ, float[] model, int modelOffset, float[] project, int projectOffset, int[] view, int viewOffset, float[] obj, int objOffset)
    {
        throw jthrowable(new JRuntimeException());
    }
    

    void glFrustumf(GL10 gl, float lt, float rt, float btm, float top, float zNear, float zFar)
    {
        throw jthrowable(new JRuntimeException());
    }
}

