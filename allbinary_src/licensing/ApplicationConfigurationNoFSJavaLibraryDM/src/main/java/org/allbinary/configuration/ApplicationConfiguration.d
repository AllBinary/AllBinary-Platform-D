// Generated Code Do Not Modify
module org_allbinary_configuration_ApplicationConfiguration;

import jall;
static import org_allbinary_game_configuration_feature_Feature;
static import org_allbinary_game_configuration_feature_Features;
static import org_allbinary_game_configuration_feature_MainFeatureFactory;
static import org_allbinary_logic_NullUtil;
static import org_allbinary_logic_communication_log_LogUtil;
static import org_allbinary_logic_string_StringMaker;
static import org_allbinary_string_CommonStrings;

class ApplicationConfiguration : JObjectBase
{
    alias Feature = org_allbinary_game_configuration_feature_Feature.Feature;
    alias Features = org_allbinary_game_configuration_feature_Features.Features;
    alias MainFeatureFactory = org_allbinary_game_configuration_feature_MainFeatureFactory.MainFeatureFactory;
    alias NullUtil = org_allbinary_logic_NullUtil.NullUtil;
    alias LogUtil = org_allbinary_logic_communication_log_LogUtil.LogUtil;
    alias StringMaker = org_allbinary_logic_string_StringMaker.StringMaker;
    alias CommonStrings = org_allbinary_string_CommonStrings.CommonStrings;
    LogUtil logUtil;
    private bool fullscreen = true;
    private bool showTitleBar = false;
    private bool progressBarView = false;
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
            this.read();
        } catch (JException e) {
            CommonStrings commonStrings = CommonStrings.getInstance();
            this.logUtil.put(commonStrings.EXCEPTION, this, commonStrings.CONSTRUCTOR, e);
        }
    }
    

    private void read()
    {
        this.setFullscreen(true);
        this.setProgressBarView(false);
        this.setShowTitleBar(false);
        this.logUtil.putF("Read Configuration: " ~ this.toString(), this, "read");
    }
    

    void write()
    {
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

