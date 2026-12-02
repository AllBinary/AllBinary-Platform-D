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
static import javax_microedition_khronos_opengles_GL10;
static import javax_microedition_khronos_opengles_GL11;
static import org_allbinary_AndroidUtil;
static import org_allbinary_image_opengles_OpenGLESGL10ImageFactory;
static import org_allbinary_image_opengles_OpenGLESGL11VBOImageFactory;
static import org_allbinary_image_opengles_OpenGLImageSpecificFactory;
static import org_allbinary_util_BasicArrayList;
static import org_allbinary_util_BasicArrayListD;
static import org_allbinary_string_CommonSeps;
static import org_allbinary_string_CommonStrings;
static import org_allbinary_logic_string_StringMaker;
static import org_allbinary_logic_string_StringUtil;
static import org_allbinary_logic_string_tokens_Tokenizer;
static import org_allbinary_logic_communication_log_PreLogUtil;
static import org_allbinary_game_configuration_feature_Features;
static import org_allbinary_logic_communication_log_LogUtil;
static import org_allbinary_graphics_opengles_OpenGLFeatureFactory;
static import org_allbinary_graphics_opengles_OpenGLFeature;

class OpenGLCapabilities : JObjectBase
{
    alias GL10 = javax_microedition_khronos_opengles_GL10.GL10;
    alias GL11 = javax_microedition_khronos_opengles_GL11.GL11;
    alias AndroidUtil = org_allbinary_AndroidUtil.AndroidUtil;
    alias OpenGLESGL10ImageFactory = org_allbinary_image_opengles_OpenGLESGL10ImageFactory.OpenGLESGL10ImageFactory;
    alias OpenGLESGL11VBOImageFactory = org_allbinary_image_opengles_OpenGLESGL11VBOImageFactory.OpenGLESGL11VBOImageFactory;
    alias OpenGLImageSpecificFactory = org_allbinary_image_opengles_OpenGLImageSpecificFactory.OpenGLImageSpecificFactory;
    alias BasicArrayList = org_allbinary_util_BasicArrayList.BasicArrayList;
    alias BasicArrayListD = org_allbinary_util_BasicArrayListD.BasicArrayListD;
    alias CommonSeps = org_allbinary_string_CommonSeps.CommonSeps;
    alias CommonStrings = org_allbinary_string_CommonStrings.CommonStrings;
    alias StringMaker = org_allbinary_logic_string_StringMaker.StringMaker;
    alias StringUtil = org_allbinary_logic_string_StringUtil.StringUtil;
    alias Tokenizer = org_allbinary_logic_string_tokens_Tokenizer.Tokenizer;
    alias PreLogUtil = org_allbinary_logic_communication_log_PreLogUtil.PreLogUtil;
    alias Features = org_allbinary_game_configuration_feature_Features.Features;
    alias LogUtil = org_allbinary_logic_communication_log_LogUtil.LogUtil;
    alias OpenGLFeatureFactory = org_allbinary_graphics_opengles_OpenGLFeatureFactory.OpenGLFeatureFactory;
    alias OpenGLFeature = org_allbinary_graphics_opengles_OpenGLFeature.OpenGLFeature;
    LogUtil logUtil;
    bool CUSTOM_GL_SURFACE_VIEW = true;
    private StringUtil stringUtil;
    private bool initialized = false;
    private string glVersionString;
    private string glShaderVersionString;
    int shaderVersion = 0;
    private string glRenderer;
    private string glVendor;
    private string glExtensions;
    private bool possiblyAccelerated;
    private string acceleratedString;
    int maxTextureSize = 64;
    string VERSION_1_0 = "1.0";
    string VERSION_1_1 = "1.1";
    string VERSION_2_0 = "2.0";
    string VERSION_3_0 = "3.0";
    string VERSION_3_1 = "3.1";
    string VERSION_3_2 = "3.2";
    string VERSION_HIGHER_THAN_EXISTS = "999.999";
    string VERSION_UNK = "Unk";
    string GL_EXT_GPU_SHADER_100 = "GL_ARB_shading_language_100";
    string GL_EXT_GPU_SHADER4 = "GL_EXT_gpu_shader4";
    private string glVersion;
    string glInstanceVersion;
    private bool glExtensionDrawTexture;
    private bool glThreedDrawTexture;
    private bool glExtensionGPUShader4;
    private bool glExtensionGPUShader100;
    private bool vertexBufferObjectSupport;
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
    this.logUtil = LogUtil.getInstance();
    this.stringUtil = StringUtil.getInstance();
    this.glVersionString = this.stringUtil.EMPTY_STRING;
    this.glShaderVersionString = this.stringUtil.EMPTY_STRING;
    this.glRenderer = this.stringUtil.EMPTY_STRING;
    this.glVendor = this.stringUtil.EMPTY_STRING;
    this.glExtensions = this.stringUtil.EMPTY_STRING;
    this.acceleratedString = this.stringUtil.EMPTY_STRING;
    this.glVersion = this.glVersionString;
    this.glInstanceVersion = this.VERSION_UNK;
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
        return this.initialized;
    }
    

    private void requireInitialization()
    {
    }
    

    void initCapabilities(GL10 gl)
    {
        string METHOD_NAME = "initGLCapabilities";
        try {
            Features features = Features.getInstance();
            OpenGLFeatureFactory openGLFeatureFactory = OpenGLFeatureFactory.getInstance();
            OpenGLImageSpecificFactory openGLImageSpecificFactory = OpenGLImageSpecificFactory.getInstance();
            StringMaker stringBuffer = new StringMaker();
            this.glVersionString = gl.glGetString(GL10.GL_VERSION);
            int GL_SHADING_LANGUAGE_VERSION = 0x8b8c;
            this.glShaderVersionString = gl.glGetString(GL_SHADING_LANGUAGE_VERSION);
            if (this.glShaderVersionString is null) {
                this.glShaderVersionString = this.stringUtil.EMPTY_STRING;
            }
            try {
                if (this.glShaderVersionString !is null && jstring_indexOf(this.glShaderVersionString, cast(wchar) '.') >= 0) {
                    int startIndex = jstring_lastIndexOf(this.glShaderVersionString, cast(wchar) ' ');
                    if (startIndex >= 0) {
                        this.glShaderVersionString = jstring_substring(this.glShaderVersionString, startIndex + 1);
                    }
                    this.shaderVersion = Integer.parseInt(jstring_replace(this.glShaderVersionString, CommonSeps.getInstance().PERIOD, StringUtil.getInstance().EMPTY_STRING));
                }
            } catch (JException e) {
                CommonStrings commonStrings = CommonStrings.getInstance();
                this.logUtil.put(commonStrings.EXCEPTION, this, METHOD_NAME, e);
            }
            this.glRenderer = gl.glGetString(GL10.GL_RENDERER);
            this.glVendor = gl.glGetString(GL10.GL_VENDOR);
            this.glExtensions = gl.glGetString(GL10.GL_EXTENSIONS);
            if (jstring_indexOf(this.glExtensions, this.GL_EXT_GPU_SHADER_100) >= 0) {
                this.glExtensionGPUShader100 = true;
            } else {
                this.glExtensionGPUShader100 = false;
            }
            if (jstring_indexOf(this.glExtensions, this.GL_EXT_GPU_SHADER4) >= 0) {
                this.glExtensionGPUShader4 = true;
            } else {
                this.glExtensionGPUShader4 = false;
            }
            if (this.glRenderer is null) {
                this.glRenderer = this.stringUtil.EMPTY_STRING;
            }
            if (jstring_indexOf(jstring_toLowerCase(this.glRenderer), "pixelflinger") >= 0) {
                this.acceleratedString = "Probably Not for " ~ this.glRenderer;
                this.possiblyAccelerated = false;
            } else {
                this.acceleratedString = "Probably for " ~ this.glRenderer;
                this.possiblyAccelerated = true;
            }
            this.glExtensionDrawTexture = false;
            if (this.glVersionString is null) {
                this.glVersionString = this.stringUtil.EMPTY_STRING;
                this.glVersion = this.VERSION_UNK;
            } else if (jstring_indexOf(this.glVersionString, " 1.0") >= 0) {
                this.glVersion = this.VERSION_1_0;
            } else if (jstring_indexOf(this.glVersionString, " 1.1") >= 0) {
                this.glVersion = this.VERSION_1_1;
            } else {
                this.glVersion = this.VERSION_UNK;
            }
            if ((jcast!(GL11)(gl) !is null)) {
                this.glInstanceVersion = this.VERSION_1_1;
            } else if ((jcast!(GL10)(gl) !is null)) {
                this.glInstanceVersion = this.VERSION_1_0;
            }
            if (this.glVendor is null) {
                this.glVendor = this.stringUtil.EMPTY_STRING;
            }
            if (this.glExtensions is null) {
                this.glExtensions = this.stringUtil.EMPTY_STRING;
            }
            if (this.possiblyAccelerated) {
                PreLogUtil.put(jstr(new StringMaker().append("VBO:?").appendboolean((this.glInstanceVersion == this.VERSION_1_1)).append("||").appendboolean(this.isExtension(openGLFeatureFactory.OPENGL_VERTEX_BUFFER_OBJECT))), this, METHOD_NAME);
                if ((this.glInstanceVersion == this.VERSION_1_1 || this.isExtension(openGLFeatureFactory.OPENGL_VERTEX_BUFFER_OBJECT))) {
                    if (AndroidUtil.isAndroid()) {
                        PreLogUtil.put("VBO implementation was detected, but disabled by default for Android", this, METHOD_NAME);
                    } else {
                        PreLogUtil.put("VBO implementation was detected, but disabled for now", this, METHOD_NAME);
                    }
                }
            }
            StringUtil stringUtil = StringUtil.getInstance();
            if (features.isDefault(openGLFeatureFactory.OPENGL_AUTO_SELECT)) {
                if (this.vertexBufferObjectSupport) {
                    openGLImageSpecificFactory.setImageFactory(new OpenGLESGL11VBOImageFactory());
                } else {
                    stringBuffer.append("OpenGL is on but ");
                    stringBuffer.append(stringUtil.toString(openGLFeatureFactory.OPENGL_DRAW_TEXTURE));
                    stringBuffer.append(" was not available");
                    PreLogUtil.put(jstr(stringBuffer), this, METHOD_NAME);
                    openGLImageSpecificFactory.setImageFactory(new OpenGLESGL10ImageFactory());
                }
            } else {
                stringBuffer.append(stringUtil.toString(openGLFeatureFactory.OPENGL_AUTO_SELECT));
                stringBuffer.append(" is not on");
                PreLogUtil.put(jstr(stringBuffer), this, METHOD_NAME);
                openGLImageSpecificFactory.setImageFactory(new OpenGLESGL10ImageFactory());
            }
            int[] maxTextureSizeArray = new int[](1);
            gl.glGetIntegerv(GL10.GL_MAX_TEXTURE_SIZE, maxTextureSizeArray, 0);
            this.maxTextureSize = maxTextureSizeArray[0];
            this.initialized = true;
        } catch (JException e) {
            CommonStrings commonStrings = CommonStrings.getInstance();
            this.logUtil.put(commonStrings.EXCEPTION, this, METHOD_NAME, e);
        }
    }
    

    private bool isExtension(OpenGLFeature gameFeature)
    {
        int index = jstring_indexOf(this.glExtensions, gameFeature.getName());
        if (index >= 0) {
            return true;
        } else {
            return false;
        }
        return false;
    }
    

    bool isGlExtensionDrawTexture()
    {
        this.requireInitialization();
        return this.glExtensionDrawTexture;
    }
    

    bool isGlExtensionGPUShader100()
    {
        return this.glExtensionGPUShader100;
    }
    

    bool isGlExtensionGPUShader4()
    {
        this.requireInitialization();
        return this.glExtensionGPUShader4;
    }
    

    string getGlVersion()
    {
        this.requireInitialization();
        return this.glVersion;
    }
    

    string getGlVersionString()
    {
        this.requireInitialization();
        return this.glVersionString;
    }
    

    string getGlShaderVersion()
    {
        this.requireInitialization();
        return this.glShaderVersionString;
    }
    

    bool isGlThreedDrawTexture()
    {
        this.requireInitialization();
        return this.glThreedDrawTexture;
    }
    

    string getGlRenderer()
    {
        this.requireInitialization();
        return this.glRenderer;
    }
    

    bool isVertexBufferObjectSupport()
    {
        this.requireInitialization();
        return this.vertexBufferObjectSupport;
    }
    

    bool isTextureSizeValid(int widthAndHeight)
    {
        this.requireInitialization();
        if (this.maxTextureSize >= widthAndHeight) {
            return true;
        }
        return false;
    }
    

    override string toString()
    {
        CommonSeps commonSeps = CommonSeps.getInstance();
        StringMaker stringBuffer = new StringMaker();
        stringBuffer.append("GL_VERSION: ");
        stringBuffer.append(this.glVersionString);
        stringBuffer.append(" GL_SHADING_LANGUAGE_VERSION: ");
        stringBuffer.append(this.glShaderVersionString);
        stringBuffer.append(" GL_RENDERER: ");
        stringBuffer.append(this.glRenderer);
        stringBuffer.append(" GL_VENDOR: ");
        stringBuffer.append(this.glVendor);
        stringBuffer.append(commonSeps.NEW_LINE);
        stringBuffer.append(" Is Accelerated: ");
        stringBuffer.append(this.acceleratedString);
        stringBuffer.append(commonSeps.NEW_LINE);
        stringBuffer.append(" VBO Support: ");
        stringBuffer.appendboolean(this.isVertexBufferObjectSupport());
        stringBuffer.append(commonSeps.NEW_LINE);
        stringBuffer.append(" Max Texture Size: ");
        stringBuffer.appendint(this.maxTextureSize);
        stringBuffer.append(commonSeps.NEW_LINE);
        stringBuffer.append(" GL_EXTENSIONS: ");
        try {
            Tokenizer tokenizer = new Tokenizer(commonSeps.SPACE);
            BasicArrayList list = tokenizer.getTokensFromString(this.glExtensions, new BasicArrayListD());
            int size = list.size();
            for (int index = 0; index < size; index++) {
                stringBuffer.append(commonSeps.NEW_LINE);
                stringBuffer.append(this.stringUtil.toString(list.objectArray[index]));
            }
        } catch (JException e) {
            CommonStrings commonStrings = CommonStrings.getInstance();
            PreLogUtil.putOE(commonStrings.EXCEPTION, this, commonStrings.TOSTRING, e);
        }
        return jstr(stringBuffer);
    }
}

