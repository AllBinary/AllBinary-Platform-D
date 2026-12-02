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
module org_allbinary_graphics_opengles_OpenGLConfiguration;

import jall;
static import java_io_Closeable;
static import java_io_DataInputStream;
static import java_io_InputStream;
static import java_io_OutputStream;
static import org_allbinary_TsUtil;
static import org_allbinary_logic_io_AbDataOutputStream;
static import org_allbinary_logic_io_FileStreamFactory;
static import org_allbinary_logic_io_StreamUtil;
static import org_allbinary_logic_io_file_FileFactory;
static import org_allbinary_string_CommonStrings;
static import org_allbinary_logic_string_StringMaker;
static import org_allbinary_logic_string_StringUtil;
static import org_allbinary_logic_communication_log_LogUtil;
static import org_allbinary_logic_communication_log_PreLogUtil;
static import org_allbinary_game_configuration_event_ChangedGameFeatureListener;
static import org_allbinary_game_configuration_feature_Feature;
static import org_allbinary_game_configuration_feature_Features;
static import org_allbinary_game_configuration_feature_MainFeatureFactory;
static import org_allbinary_logic_NullUtil;
static import org_allbinary_logic_io_NullCloseable;
static import org_allbinary_graphics_opengles_OpenGLFeatureFactory;
static import org_allbinary_graphics_opengles_OpenGLFeature;

class OpenGLConfiguration : JObjectBase
{
    alias Closeable = java_io_Closeable.Closeable;
    alias DataInputStream = java_io_DataInputStream.DataInputStream;
    alias InputStream = java_io_InputStream.InputStream;
    alias OutputStream = java_io_OutputStream.OutputStream;
    alias TsUtil = org_allbinary_TsUtil.TsUtil;
    alias AbDataOutputStream = org_allbinary_logic_io_AbDataOutputStream.AbDataOutputStream;
    alias FileStreamFactory = org_allbinary_logic_io_FileStreamFactory.FileStreamFactory;
    alias StreamUtil = org_allbinary_logic_io_StreamUtil.StreamUtil;
    alias FileFactory = org_allbinary_logic_io_file_FileFactory.FileFactory;
    alias CommonStrings = org_allbinary_string_CommonStrings.CommonStrings;
    alias StringMaker = org_allbinary_logic_string_StringMaker.StringMaker;
    alias StringUtil = org_allbinary_logic_string_StringUtil.StringUtil;
    alias LogUtil = org_allbinary_logic_communication_log_LogUtil.LogUtil;
    alias PreLogUtil = org_allbinary_logic_communication_log_PreLogUtil.PreLogUtil;
    alias ChangedGameFeatureListener = org_allbinary_game_configuration_event_ChangedGameFeatureListener.ChangedGameFeatureListener;
    alias Feature = org_allbinary_game_configuration_feature_Feature.Feature;
    alias Features = org_allbinary_game_configuration_feature_Features.Features;
    alias MainFeatureFactory = org_allbinary_game_configuration_feature_MainFeatureFactory.MainFeatureFactory;
    alias NullUtil = org_allbinary_logic_NullUtil.NullUtil;
    alias NullCloseable = org_allbinary_logic_io_NullCloseable.NullCloseable;
    alias OpenGLFeatureFactory = org_allbinary_graphics_opengles_OpenGLFeatureFactory.OpenGLFeatureFactory;
    alias OpenGLFeature = org_allbinary_graphics_opengles_OpenGLFeature.OpenGLFeature;
    LogUtil logUtil;
    private string FILE = "OpenGLConfiguration.dat";
    private CommonStrings commonStrings;
    private TsUtil tsUtil;
    private bool opengl = false;
    private OpenGLFeature type;
    private OpenGLFeature imageColor;
    private OpenGLFeature color;
    private OpenGLFeature versionSelector;
    private static __gshared JObject jcell_instance;
    private static ref JObject instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = NullUtil.getInstance().NULL_OBJECT;
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_OpenGLConfiguration()
{
    this.logUtil = LogUtil.getInstance();
    this.commonStrings = CommonStrings.getInstance();
    this.tsUtil = TsUtil.getInstance();
    this.type = OpenGLFeatureFactory.getInstance().OPENGL_AS_GAME_THREAD;
    this.imageColor = OpenGLFeatureFactory.getInstance().IMAGE_COLOR_DEPTH_4444;
    this.color = OpenGLFeatureFactory.getInstance().IMAGE_COLOR_DEPTH_4444;
    this.versionSelector = OpenGLFeatureFactory.getInstance().OPENGL_AUTO_SELECT;
}
    

    static OpenGLConfiguration getInstance()
    {
        if (OpenGLConfiguration.instance is NullUtil.getInstance().NULL_OBJECT) {
            OpenGLConfiguration.instance = new OpenGLConfiguration();
        }
        return jcast!(OpenGLConfiguration)(OpenGLConfiguration.instance);
    }
    

    this()
    {
        this.jfields_OpenGLConfiguration();
        try {
            if (FileFactory.getInstance_jstatic().isFile(this.FILE)) {
                this.read();
            } else {
                this.write();
            }
        } catch (JException e) {
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.CONSTRUCTOR, e);
        }
    }
    

    private void read()
    {
        OpenGLFeatureFactory openGLFeatureFactory = OpenGLFeatureFactory.getInstance();
        FileStreamFactory fileInputStreamFactory = FileStreamFactory.getInstance();
        InputStream fileInputStream = fileInputStreamFactory.getFileInputStreamInstance(StringUtil.getInstance().EMPTY_STRING, this.FILE);
        DataInputStream dataInputStream = new DataInputStream(fileInputStream);
        int openGLValue = dataInputStream.readInt();
        if (openGLValue == 0) {
            this.setOpenGL(false);
        } else if (openGLValue == 1) {
            this.setOpenGL(true);
        } else {
            throw jthrowable(new JException("Invalid OpenGL Setting"));
        }
        string version_ = dataInputStream.readUTF();
        if (this.tsUtil.compareTo(version_, openGLFeatureFactory.OPENGL_AUTO_SELECT.getName()) == 0) {
            this.setVersionSelector(openGLFeatureFactory.OPENGL_AUTO_SELECT);
        } else if (this.tsUtil.compareTo(version_, openGLFeatureFactory.OPENGL_MINIMUM.getName()) == 0) {
            this.setVersionSelector(openGLFeatureFactory.OPENGL_MINIMUM);
        } else {
            throw jthrowable(new JException("OpenGLConfiguration: Error reading version selector: " ~ version_));
        }
        string type = dataInputStream.readUTF();
        if (this.tsUtil.compareTo(type, openGLFeatureFactory.OPENGL_AS_GAME_THREAD.getName()) == 0) {
            this.setType(openGLFeatureFactory.OPENGL_AS_GAME_THREAD);
        } else if (this.tsUtil.compareTo(type, openGLFeatureFactory.OPENGL_AND_GAME_HAVE_DIFFERENT_THREADS.getName()) == 0) {
            this.setType(openGLFeatureFactory.OPENGL_AND_GAME_HAVE_DIFFERENT_THREADS);
        } else {
            throw jthrowable(new JException("OpenGLConfiguration: Error reading image color"));
        }
        string imageColor = dataInputStream.readUTF();
        if (this.tsUtil.compareTo(imageColor, openGLFeatureFactory.IMAGE_COLOR_DEPTH_4444.getName()) == 0) {
            this.setImageColor(openGLFeatureFactory.IMAGE_COLOR_DEPTH_4444);
        } else if (this.tsUtil.compareTo(imageColor, openGLFeatureFactory.IMAGE_COLOR_DEPTH_4444.getName()) == 0) {
            this.setImageColor(openGLFeatureFactory.IMAGE_COLOR_DEPTH_4444);
        } else if (this.tsUtil.compareTo(imageColor, openGLFeatureFactory.IMAGE_COLOR_DEPTH_4444.getName()) == 0) {
            this.setImageColor(openGLFeatureFactory.IMAGE_COLOR_DEPTH_4444);
        } else {
            throw jthrowable(new JException("OpenGLConfiguration: Error reading image color: " ~ imageColor));
        }
        string color = dataInputStream.readUTF();
        if (this.tsUtil.compareTo(color, openGLFeatureFactory.OPENGL_COLOR_DEPTH_4444.getName()) == 0) {
            this.setColor(openGLFeatureFactory.OPENGL_COLOR_DEPTH_4444);
        } else if (this.tsUtil.compareTo(color, openGLFeatureFactory.OPENGL_COLOR_DEPTH_565.getName()) == 0) {
            this.setColor(openGLFeatureFactory.OPENGL_COLOR_DEPTH_565);
        } else if (this.tsUtil.compareTo(color, openGLFeatureFactory.OPENGL_COLOR_DEPTH_8888.getName()) == 0) {
            this.setColor(openGLFeatureFactory.OPENGL_COLOR_DEPTH_8888);
        } else {
            throw jthrowable(new JException("OpenGLConfiguration: Error reading color: " ~ color));
        }
        PreLogUtil.put("Read Configuration: " ~ this.toString(), this, "read");
    }
    

    void write()
    {
        Closeable closeable = NullCloseable.NULL_CLOSEABLE;
        try {
            PreLogUtil.put("Write Configuration: " ~ this.toString(), this, "write");
            FileStreamFactory fileInputStreamFactory = FileStreamFactory.getInstance();
            OutputStream fileOutputStream = fileInputStreamFactory.getFileOutputStreamInstance(StringUtil.getInstance().EMPTY_STRING, this.FILE);
            AbDataOutputStream dataOutputStream = new AbDataOutputStream(fileOutputStream);
            closeable = dataOutputStream;
            if (this.isOpenGL()) {
                dataOutputStream.writeInt(1);
            } else {
                dataOutputStream.writeInt(0);
            }
            dataOutputStream.writeUTF(this.getVersionSelector().getName());
            dataOutputStream.writeUTF(this.getType().getName());
            dataOutputStream.writeUTF(this.getImageColor().getName());
            dataOutputStream.writeUTF(this.getColor().getName());
            dataOutputStream.flush();
        } catch (JException e) {
            throw jthrowable(e);
        } finally {
            StreamUtil.getInstance().close(closeable);
        }
    }
    

    void init_()
    {
        Features features = Features.getInstance();
        if (ChangedGameFeatureListener.getInstance().isChangedFeature(MainFeatureFactory.getInstance().STATIC)) {
            OpenGLFeatureFactory openGLFeatureFactory = OpenGLFeatureFactory.getInstance();
            if (this.isOpenGL()) {
                if (features.isFeature(openGLFeatureFactory.OPENGL_2D) || features.isFeature(openGLFeatureFactory.OPENGL_3D) || features.isFeature(openGLFeatureFactory.OPENGL_2D_AND_3D)) {
                    if (!features.isDefault(OpenGLFeatureFactory.getInstance().OPENGL)) {
                        this.logUtil.putF("Turning on OpenGL as Default", this, this.commonStrings.INIT);
                        features.addDefault(OpenGLFeatureFactory.getInstance().OPENGL);
                        this.logUtil.putF("Using OpenGL Type Feature: " ~ jstr(this.getType()), this, this.commonStrings.INIT);
                        features.addDefault(this.getType());
                        this.logUtil.putF("Using OpenGL ImageColor Feature: " ~ jstr(this.getImageColor()), this, this.commonStrings.INIT);
                        features.addDefault(this.getImageColor());
                        this.logUtil.putF("Using OpenGL Color Feature: " ~ jstr(this.getColor()), this, this.commonStrings.INIT);
                        features.addDefault(this.getColor());
                        this.logUtil.putF("Using OpenGL Version Selector Feature: " ~ jstr(this.getVersionSelector()), this, this.commonStrings.INIT);
                        features.addDefault(this.getVersionSelector());
                    }
                } else {
                    this.logUtil.putF("OpenGL is enabled, but this game does not support OpenGL (Probably from installing with the same package name from a game that had OpenGL available)", this, this.commonStrings.INIT);
                }
            } else {
                this.logUtil.putF("OpenGL is Off", this, this.commonStrings.INIT);
            }
        } else {
            if (this.isOpenGL() && !features.isDefault(OpenGLFeatureFactory.getInstance().OPENGL)) {
                PreLogUtil.put("OpenGL is set but not Enabled since statics where not cleared (Reboot or Complete exit is Required)", this, this.commonStrings.INIT);
            }
        }
        PreLogUtil.put(this.toString(), this, this.commonStrings.INIT);
    }
    

    void update(Feature gameFeature, bool colorLocked)
    {
        Features features = Features.getInstance();
        OpenGLFeatureFactory openGLFeatureFactory = OpenGLFeatureFactory.getInstance();
        bool modified = false;
        if (gameFeature is openGLFeatureFactory.OPENGL) {
            if (features.isFeature(gameFeature)) {
                if (!this.isOpenGL()) {
                    this.setOpenGL(true);
                    modified = true;
                }
            } else {
                if (this.isOpenGL()) {
                    this.setOpenGL(false);
                    modified = true;
                }
            }
        }
        if (gameFeature is openGLFeatureFactory.OPENGL_AND_GAME_HAVE_DIFFERENT_THREADS || gameFeature is openGLFeatureFactory.OPENGL_AS_GAME_THREAD) {
            if (features.isFeature(gameFeature)) {
                if (gameFeature !is this.getType()) {
                    this.setType(jcast!(OpenGLFeature)(gameFeature));
                    modified = true;
                }
            }
        }
        if (gameFeature is openGLFeatureFactory.IMAGE_COLOR_DEPTH_4444 || gameFeature is openGLFeatureFactory.IMAGE_COLOR_DEPTH_565 || gameFeature is openGLFeatureFactory.IMAGE_COLOR_DEPTH_8888) {
            if (features.isFeature(gameFeature)) {
                if (this.getImageColor() !is gameFeature) {
                    this.setImageColor(jcast!(OpenGLFeature)(gameFeature));
                    if (colorLocked) {
                        if (gameFeature is openGLFeatureFactory.IMAGE_COLOR_DEPTH_4444) {
                            this.setColor(openGLFeatureFactory.OPENGL_COLOR_DEPTH_4444);
                        } else if (gameFeature is openGLFeatureFactory.IMAGE_COLOR_DEPTH_565) {
                            this.setColor(openGLFeatureFactory.OPENGL_COLOR_DEPTH_565);
                        } else if (gameFeature is openGLFeatureFactory.IMAGE_COLOR_DEPTH_8888) {
                            this.setColor(openGLFeatureFactory.OPENGL_COLOR_DEPTH_8888);
                        }
                    }
                    modified = true;
                }
            }
        }
        if (gameFeature is openGLFeatureFactory.OPENGL_COLOR_DEPTH_4444 || gameFeature is openGLFeatureFactory.OPENGL_COLOR_DEPTH_565 || gameFeature is openGLFeatureFactory.OPENGL_COLOR_DEPTH_8888) {
            if (features.isFeature(gameFeature)) {
                if (this.getColor() !is gameFeature) {
                    this.setColor(jcast!(OpenGLFeature)(gameFeature));
                    modified = true;
                }
            }
        }
        if (gameFeature is openGLFeatureFactory.OPENGL_AUTO_SELECT || gameFeature is openGLFeatureFactory.OPENGL_MINIMUM) {
            if (features.isFeature(gameFeature)) {
                this.setVersionSelector(jcast!(OpenGLFeature)(gameFeature));
            }
            modified = true;
        }
        if (modified) {
            this.write();
        }
    }
    

    void setOpenGL(bool opengl)
    {
        this.opengl = opengl;
    }
    

    bool isOpenGL()
    {
        return this.opengl;
    }
    

    void setImageColor(OpenGLFeature imageColor)
    {
        this.imageColor = imageColor;
    }
    

    OpenGLFeature getImageColor()
    {
        return this.imageColor;
    }
    

    void setColor(OpenGLFeature color)
    {
        this.color = color;
    }
    

    OpenGLFeature getColor()
    {
        return this.color;
    }
    

    void setVersionSelector(OpenGLFeature versionSelector)
    {
        this.versionSelector = versionSelector;
    }
    

    OpenGLFeature getVersionSelector()
    {
        return this.versionSelector;
    }
    

    void setType(OpenGLFeature type)
    {
        this.type = type;
    }
    

    OpenGLFeature getType()
    {
        return this.type;
    }
    

    override string toString()
    {
        StringMaker stringBuffer = new StringMaker();
        StringUtil stringUtil = StringUtil.getInstance();
        stringBuffer.append(" isOpenGL: ");
        stringBuffer.appendboolean(this.isOpenGL());
        stringBuffer.append(" VersionSelector: ");
        stringBuffer.append(stringUtil.toString(this.getVersionSelector()));
        stringBuffer.append(" Type: ");
        stringBuffer.append(stringUtil.toString(this.getType()));
        stringBuffer.append(" Image Color: ");
        stringBuffer.append(stringUtil.toString(this.getImageColor()));
        stringBuffer.append(" Color: ");
        stringBuffer.append(stringUtil.toString(this.getColor()));
        return jstr(stringBuffer);
    }
}

