// Generated Code Do Not Modify
module org_allbinary_configuration_ApplicationConfiguration;

import jall;
static import java_io_Closeable;
static import java_io_InputStream;
static import java_io_OutputStream;
static import org_allbinary_game_configuration_feature_Feature;
static import org_allbinary_game_configuration_feature_Features;
static import org_allbinary_game_configuration_feature_MainFeatureFactory;
static import org_allbinary_logic_NullUtil;
static import org_allbinary_logic_communication_log_LogUtil;
static import org_allbinary_logic_io_AbDataInputStream;
static import org_allbinary_logic_io_AbDataOutputStream;
static import org_allbinary_logic_io_FileStreamFactory;
static import org_allbinary_logic_io_NullCloseable;
static import org_allbinary_logic_io_StreamUtil;
static import org_allbinary_logic_io_file_FileFactory;
static import org_allbinary_logic_string_StringMaker;
static import org_allbinary_logic_string_StringUtil;
static import org_allbinary_string_CommonStrings;

class ApplicationConfiguration : JObjectBase
{
    alias Closeable = java_io_Closeable.Closeable;
    alias InputStream = java_io_InputStream.InputStream;
    alias OutputStream = java_io_OutputStream.OutputStream;
    alias Feature = org_allbinary_game_configuration_feature_Feature.Feature;
    alias Features = org_allbinary_game_configuration_feature_Features.Features;
    alias MainFeatureFactory = org_allbinary_game_configuration_feature_MainFeatureFactory.MainFeatureFactory;
    alias NullUtil = org_allbinary_logic_NullUtil.NullUtil;
    alias LogUtil = org_allbinary_logic_communication_log_LogUtil.LogUtil;
    alias AbDataInputStream = org_allbinary_logic_io_AbDataInputStream.AbDataInputStream;
    alias AbDataOutputStream = org_allbinary_logic_io_AbDataOutputStream.AbDataOutputStream;
    alias FileStreamFactory = org_allbinary_logic_io_FileStreamFactory.FileStreamFactory;
    alias NullCloseable = org_allbinary_logic_io_NullCloseable.NullCloseable;
    alias StreamUtil = org_allbinary_logic_io_StreamUtil.StreamUtil;
    alias FileFactory = org_allbinary_logic_io_file_FileFactory.FileFactory;
    alias StringMaker = org_allbinary_logic_string_StringMaker.StringMaker;
    alias StringUtil = org_allbinary_logic_string_StringUtil.StringUtil;
    alias CommonStrings = org_allbinary_string_CommonStrings.CommonStrings;
    LogUtil logUtil;
    private bool fullscreen = true;
    private bool showTitleBar = false;
    private bool progressBarView = false;
    private string FILE = "ReloadConfiguration.dat";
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
private void jfields_ApplicationConfiguration()
{
    this.logUtil = LogUtil.getInstance();
}
    

    static ApplicationConfiguration getInstance()
    {
        if (ApplicationConfiguration.instance is NullUtil.getInstance().NULL_OBJECT) {
            ApplicationConfiguration.instance = new ApplicationConfiguration();
        }
        return jcast!(ApplicationConfiguration)(ApplicationConfiguration.instance);
    }
    

    this()
    {
        this.jfields_ApplicationConfiguration();
        try {
            if (FileFactory.getInstance_jstatic().isFile(this.FILE)) {
                this.read();
            } else {
                this.write();
            }
        } catch (JException e) {
            CommonStrings commonStrings = CommonStrings.getInstance();
            this.logUtil.put(commonStrings.EXCEPTION, this, commonStrings.CONSTRUCTOR, e);
        }
    }
    

    private void read()
    {
        FileStreamFactory fileInputStreamFactory = FileStreamFactory.getInstance();
        InputStream fileInputStream = fileInputStreamFactory.getFileInputStreamInstance(StringUtil.getInstance().EMPTY_STRING, this.FILE);
        AbDataInputStream dataInputStream = new AbDataInputStream(fileInputStream);
        int fullScreen = dataInputStream.readInt();
        if (fullScreen == 0) {
            this.setFullscreen(false);
        } else if (fullScreen == 1) {
            this.setFullscreen(true);
        } else {
            throw jthrowable(new JException("Invalid FullScreen ActivityConfiguration"));
        }
        int progressBarView = dataInputStream.readInt();
        if (progressBarView == 0) {
            this.setProgressBarView(false);
        } else if (progressBarView == 1) {
            this.setProgressBarView(true);
        } else {
            throw jthrowable(new JException("Invalid ProgressBarView ActivityConfiguration"));
        }
        int showTitleBar = dataInputStream.readInt();
        if (showTitleBar == 0) {
            this.setShowTitleBar(false);
        } else if (showTitleBar == 1) {
            this.setShowTitleBar(true);
        } else {
            throw jthrowable(new JException("Invalid ShowTitleBar ActivityConfiguration"));
        }
        this.logUtil.putF("Read Configuration: " ~ this.toString(), this, "read");
    }
    

    void write()
    {
        Closeable closeable = NullCloseable.NULL_CLOSEABLE;
        try {
            this.logUtil.putF("Write Configuration: " ~ this.toString(), this, "write");
            FileStreamFactory fileInputStreamFactory = FileStreamFactory.getInstance();
            OutputStream fileOutputStream = fileInputStreamFactory.getFileOutputStreamInstance(StringUtil.getInstance().EMPTY_STRING, this.FILE);
            AbDataOutputStream dataOutputStream = new AbDataOutputStream(fileOutputStream);
            closeable = dataOutputStream;
            if (this.isFullscreen()) {
                dataOutputStream.writeInt(1);
            } else {
                dataOutputStream.writeInt(0);
            }
            if (this.isProgressBarView()) {
                dataOutputStream.writeInt(1);
            } else {
                dataOutputStream.writeInt(0);
            }
            if (this.isShowTitleBar()) {
                dataOutputStream.writeInt(1);
            } else {
                dataOutputStream.writeInt(0);
            }
            dataOutputStream.flush();
        } catch (JException e) {
            throw jthrowable(e);
        } finally {
            StreamUtil.getInstance().close(closeable);
        }
    }
    

    void update(Feature gameFeature)
    {
        if (gameFeature is MainFeatureFactory.getInstance().FULL_SCREEN) {
            Features features = Features.getInstance();
            if (features.isFeature(gameFeature)) {
                if (!this.isFullscreen()) {
                    this.setFullscreen(true);
                    this.write();
                }
            } else {
                if (this.isFullscreen()) {
                    this.setFullscreen(false);
                    this.write();
                }
            }
        }
    }
    

    void setFullscreen(bool fullscreen)
    {
        this.fullscreen = fullscreen;
    }
    

    bool isFullscreen()
    {
        return this.fullscreen;
    }
    

    void setShowTitleBar(bool showTitleBar)
    {
        this.showTitleBar = showTitleBar;
    }
    

    bool isShowTitleBar()
    {
        return this.showTitleBar;
    }
    

    void setProgressBarView(bool progressBarView)
    {
        this.progressBarView = progressBarView;
    }
    

    bool isProgressBarView()
    {
        return this.progressBarView;
    }
    

    override string toString()
    {
        StringMaker stringBuffer = new StringMaker();
        stringBuffer.append("isFullscreen: ");
        stringBuffer.appendboolean(this.isFullscreen());
        stringBuffer.append(" isProgressBarView: ");
        stringBuffer.appendboolean(this.isProgressBarView());
        stringBuffer.append(" isShowTitleBar: ");
        stringBuffer.appendboolean(this.isShowTitleBar());
        return jstr(stringBuffer);
    }
}

