/*
 *
 * AllBinary Open License Version 1
 * Copyright (c) 2011 AllBinary
 * 
 * By agreeing to this license you and any business entity you represent are
 * legally bound to the AllBinary Open License Version 1 legal agreement.
 * 
 * You may obtain the AllBinary Open License Version 1 legal agreement from
 * AllBinary or the root directory of AllBinary's AllBinary Platform repository.
 * 
 * Created By: Travis Berthelot
 *  
 */
// Generated Code Do Not Modify
module org_allbinary_graphics_opengles_OpenGLCapabilities;

import jall;
static import org_allbinary_logic_string_StringUtil;

class OpenGLCapabilities : JObjectBase
{
    alias StringUtil = org_allbinary_logic_string_StringUtil.StringUtil;
    bool CUSTOM_GL_SURFACE_VIEW = true;
    string VERSION_1_0 = "1.0";
    string VERSION_1_1 = "1.1";
    string VERSION_2_0 = "2.0";
    string VERSION_3_0 = "3.0";
    string VERSION_3_1 = "3.1";
    string VERSION_3_2 = "3.2";
    string VERSION_HIGHER_THAN_EXISTS = "999.999";
    private string glVersion;
    int shaderVersion = 0;
    string glInstanceVersion;
    int maxTextureSize = 64;
    private static __gshared OpenGLCapabilities jcell_instance;
    private static ref OpenGLCapabilities instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new OpenGLCapabilities();
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_OpenGLCapabilities()
{
    this.glVersion = StringUtil.getInstance().EMPTY_STRING;
    this.glInstanceVersion = StringUtil.getInstance().EMPTY_STRING;
}
    

    static OpenGLCapabilities getInstance()
    {
        return OpenGLCapabilities.instance;
    }
    

    this()
    {
        this.jfields_OpenGLCapabilities();
    }
    

    bool isInitialized()
    {
        return true;
    }
    

    void initCapabilities(JObject gl)
    {
    }
    

    bool isGlExtensionDrawTexture()
    {
        return false;
    }
    

    string getGlVersion()
    {
        return this.glVersion;
    }
    

    bool isVertexBufferObjectSupport()
    {
        return false;
    }
    

    bool isTextureSizeValid(int widthAndHeight)
    {
        return true;
    }
}

