// Generated Code Do Not Modify
module org_allbinary_graphics_opengles_OpenGLProcessor;

import jall;
static import javax_microedition_khronos_opengles_GL10;
static import org_allbinary_logic_communication_log_LogUtil;
static import org_allbinary_string_CommonStrings;

class OpenGLProcessor : JObjectBase
{
    alias GL10 = javax_microedition_khronos_opengles_GL10.GL10;
    alias LogUtil = org_allbinary_logic_communication_log_LogUtil.LogUtil;
    alias CommonStrings = org_allbinary_string_CommonStrings.CommonStrings;
    LogUtil logUtil;
    CommonStrings commonStrings;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_OpenGLProcessor()
{
    this.logUtil = LogUtil.getInstance();
    this.commonStrings = CommonStrings.getInstance();
}

this()
{
    this.jfields_OpenGLProcessor();
}
    

    void process(GL10 gl)
    {
    }
}

