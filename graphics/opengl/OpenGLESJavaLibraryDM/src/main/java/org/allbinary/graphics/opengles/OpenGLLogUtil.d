// Generated Code Do Not Modify
module org_allbinary_graphics_opengles_OpenGLLogUtil;

import jall;
static import javax_microedition_khronos_opengles_GL10;
static import javax_microedition_lcdui_Image;
static import org_allbinary_image_opengles_OpenGLStrings;
static import org_allbinary_logic_string_StringMaker;
static import org_allbinary_logic_communication_log_ForcedLogUtil;
static import org_allbinary_logic_communication_log_PreLogUtil;

class OpenGLLogUtil : JObjectBase
{
    alias GL10 = javax_microedition_khronos_opengles_GL10.GL10;
    alias Image = javax_microedition_lcdui_Image.Image;
    alias OpenGLStrings = org_allbinary_image_opengles_OpenGLStrings.OpenGLStrings;
    alias StringMaker = org_allbinary_logic_string_StringMaker.StringMaker;
    alias ForcedLogUtil = org_allbinary_logic_communication_log_ForcedLogUtil.ForcedLogUtil;
    alias PreLogUtil = org_allbinary_logic_communication_log_PreLogUtil.PreLogUtil;
    private string MAX_TEXTURE = " Max Texture Size: ";
    private string LOG_ERROR = "logError";
    private string IMAGE = " Image: ";
    private static __gshared OpenGLLogUtil jcell_instance;
    private static ref OpenGLLogUtil instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new OpenGLLogUtil();
}
    

    static OpenGLLogUtil getInstance()
    {
        return OpenGLLogUtil.instance;
    }
    

    void logError(GL10 gl)
    {
        int error = gl.glGetError();
        if (error != GL10.GL_NO_ERROR) {
            StringMaker stringBuffer = new StringMaker();
            stringBuffer.append(OpenGLStrings.getInstance().GL_ERROR_LABEL);
            stringBuffer.appendint(error);
            if (error == 1281) {
                stringBuffer.append(this.MAX_TEXTURE);
                int[] maxTextureSize = new int[](1);
                gl.glGetIntegerv(GL10.GL_MAX_TEXTURE_SIZE, maxTextureSize, 0);
                stringBuffer.appendint(maxTextureSize[0]);
            }
            if (error == 1280) {
                PreLogUtil.put(jstr(stringBuffer), this, OpenGLStrings.getInstance().SET);
            } else {
                ForcedLogUtil.log(jstr(stringBuffer), this);
            }
        }
    }
    

    void logError(GL10 gl, Image image)
    {
        int error = gl.glGetError();
        if (error != GL10.GL_NO_ERROR) {
            StringMaker stringBuffer = new StringMaker();
            stringBuffer.append(OpenGLStrings.getInstance().GL_ERROR_LABEL);
            stringBuffer.appendint(error);
            if (error == 1281) {
                stringBuffer.append(this.MAX_TEXTURE);
                int[] maxTextureSize = new int[](1);
                gl.glGetIntegerv(GL10.GL_MAX_TEXTURE_SIZE, maxTextureSize, 0);
                stringBuffer.appendint(maxTextureSize[0]);
            }
            stringBuffer.append(this.IMAGE);
            stringBuffer.append(jstr(image));
            PreLogUtil.put(jstr(stringBuffer), this, this.LOG_ERROR);
        }
    }
}

