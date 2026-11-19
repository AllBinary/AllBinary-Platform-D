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
module org_allbinary_graphics_displayable_DisplayInfoSingleton;

import jall;
static import javax_microedition_lcdui_Displayable;
static import org_allbinary_AndroidUtil;
static import org_allbinary_game_configuration_feature_Features;
static import org_allbinary_graphics_displayable_event_DisplayChangeEvent;
static import org_allbinary_graphics_displayable_event_DisplayChangeEventHandler;
static import org_allbinary_graphics_displayable_event_LastDisplayChangeEventHandler;
static import org_allbinary_graphics_opengles_OpenGLFeatureFactory;
static import org_allbinary_graphics_threed_SWTJOGLProcessor;
static import org_allbinary_logic_communication_log_LogUtil;
static import org_allbinary_logic_communication_log_PreLogUtil;
static import org_allbinary_logic_string_StringMaker;
static import org_allbinary_logic_system_os_GenericOperatingSystem;
static import org_allbinary_logic_system_os_OperatingSystemFactory;
static import org_allbinary_string_CommonLabels;
static import org_allbinary_string_CommonSeps;
static import org_allbinary_string_CommonStrings;
static import org_allbinary_util_BasicArrayList;
static import org_allbinary_util_BasicArrayListD;
static import org_allbinary_graphics_displayable_BaseScalable;
static import org_allbinary_graphics_displayable_ScalableListener;

class DisplayInfoSingleton : JObjectBase
{
    alias Displayable = javax_microedition_lcdui_Displayable.Displayable;
    alias AndroidUtil = org_allbinary_AndroidUtil.AndroidUtil;
    alias Features = org_allbinary_game_configuration_feature_Features.Features;
    alias DisplayChangeEvent = org_allbinary_graphics_displayable_event_DisplayChangeEvent.DisplayChangeEvent;
    alias DisplayChangeEventHandler = org_allbinary_graphics_displayable_event_DisplayChangeEventHandler.DisplayChangeEventHandler;
    alias LastDisplayChangeEventHandler = org_allbinary_graphics_displayable_event_LastDisplayChangeEventHandler.LastDisplayChangeEventHandler;
    alias OpenGLFeatureFactory = org_allbinary_graphics_opengles_OpenGLFeatureFactory.OpenGLFeatureFactory;
    alias SWTJOGLProcessor = org_allbinary_graphics_threed_SWTJOGLProcessor.SWTJOGLProcessor;
    alias LogUtil = org_allbinary_logic_communication_log_LogUtil.LogUtil;
    alias PreLogUtil = org_allbinary_logic_communication_log_PreLogUtil.PreLogUtil;
    alias StringMaker = org_allbinary_logic_string_StringMaker.StringMaker;
    alias GenericOperatingSystem = org_allbinary_logic_system_os_GenericOperatingSystem.GenericOperatingSystem;
    alias OperatingSystemFactory = org_allbinary_logic_system_os_OperatingSystemFactory.OperatingSystemFactory;
    alias CommonLabels = org_allbinary_string_CommonLabels.CommonLabels;
    alias CommonSeps = org_allbinary_string_CommonSeps.CommonSeps;
    alias CommonStrings = org_allbinary_string_CommonStrings.CommonStrings;
    alias BasicArrayList = org_allbinary_util_BasicArrayList.BasicArrayList;
    alias BasicArrayListD = org_allbinary_util_BasicArrayListD.BasicArrayListD;
    alias BaseScalable = org_allbinary_graphics_displayable_BaseScalable.BaseScalable;
    alias ScalableListener = org_allbinary_graphics_displayable_ScalableListener.ScalableListener;
    LogUtil logUtil;
    private CommonLabels commonLabels;
    private CommonSeps commonSeps;
    private CommonStrings commonStrings;
    string ORIENTATION = "ORIENTATION";
    string ADJUSTING_FOR_SCALING_IN_PORTRAIT = "Adjusting for Scaling in portrait display ratio: ";
    string ADJUSTING_FOR_SCALING_IN_LANDSCAPE = "Adjusting for Scaling in landscape display ratio: ";
    private int[] last;
    private int[] lastHalf;
    private int[] full;
    private int top;
    private int left;
    private int xOffset;
    private int yOffset;
    private float scaleLargestTo = 0;
    int WIDTH = 0;
    int HEIGHT = 1;
    int CUSTOM_WIDTH = 2;
    int CUSTOM_HEIGHT = 3;
    private BaseScalable scalableListener;
    private float displayRatio = 0;
    private float ratio = 1.0f;
    private string SET_LAST_SIZE_METHOD_NAME = "setLastSize";
    private string FULL_WIDTH = " FullWidth: ";
    private string FULL_HEIGHT = " FullHeight: ";
    private string LAST_WIDTH = "LastWidth: ";
    private string LAST_HEIGHT = " LastHeight: ";
    private string PORTRAIT = "Portrait";
    private string LANDSCAPE = "Landscape";
    DisplayChangeEvent displayChangeEvent;
    private string FIRE_METHOD_NAME = "fire";
    private string REASON = "reason: ";
    private string UPDATE_FROM_ORIENTATION_CHANGE = "Updating from Orientation Change ";
    private BasicArrayList list;
    private string DISPLAY_INFO = "Display Info: ";
    private string FULL = "full";
    private string LAST = "last";
    private string LAST_HALF = "lastHalf";
    private static __gshared DisplayInfoSingleton jcell_SINGLETON;
    private static ref DisplayInfoSingleton SINGLETON() { jclinit(); return jcell_SINGLETON; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_SINGLETON = new DisplayInfoSingleton();
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_DisplayInfoSingleton()
{
    this.logUtil = LogUtil.getInstance();
    this.commonLabels = CommonLabels.getInstance();
    this.commonSeps = CommonSeps.getInstance();
    this.commonStrings = CommonStrings.getInstance();
    this.last = new int[](4);
    this.lastHalf = new int[](4);
    this.full = new int[](4);
    this.scalableListener = new BaseScalable();
    this.displayChangeEvent = new DisplayChangeEvent(this);
    this.list = new BasicArrayListD();
}
    

    static DisplayInfoSingleton getInstance()
    {
        return DisplayInfoSingleton.SINGLETON;
    }
    

    this()
    {
        this.jfields_DisplayInfoSingleton();
        int size = cast(int) this.last.length;
        for (int index = 0; index < size; index++) {
            this.last[index] = 0;
            this.lastHalf[index] = 0;
            this.full[index] = 0;
        }
        if (AndroidUtil.isAndroid()) {
            this.scaleLargestTo = 640.0f;
        } else {
            this.scaleLargestTo = 1080.0f;
        }
    }
    

    int[] getLastHalf()
    {
        return this.lastHalf;
    }
    

    int[] getLast()
    {
        return this.last;
    }
    

    int[] getFull()
    {
        return this.full;
    }
    

    float getScaleLargestTo()
    {
        return this.scaleLargestTo;
    }
    

    void setScaleLargestTo(int scaleLargestTo)
    {
        this.scaleLargestTo = cast(float) (scaleLargestTo);
    }
    

    void setLastSize(int aLastWidth, int aLastHeight, string reason)
    {
        if (this.full[this.WIDTH] != aLastWidth || this.full[this.HEIGHT] != aLastHeight) {
            this.setLastSizeForce(aLastWidth, aLastHeight, reason);
        }
    }
    

    private void setLastSizeForce(int aLastWidth, int aLastHeight, string reason)
    {
        StringMaker stringMaker = new StringMaker();
        this.logUtil.putF(jstr(stringMaker.append(CommonLabels.getInstance().START_LABEL).append(reason)), this, this.SET_LAST_SIZE_METHOD_NAME);
        int aFullWidth = aLastWidth;
        int aFullHeight = aLastHeight;
        stringMaker.delete_(0, stringMaker.length());
        this.logUtil.putF(jstr(stringMaker.append(this.FULL_WIDTH).appendint(aFullWidth).append(this.FULL_HEIGHT).appendint(aFullHeight).append(this.toString())), this, this.SET_LAST_SIZE_METHOD_NAME);
        GenericOperatingSystem operatingSystemInterface = OperatingSystemFactory.getInstance().getOperatingSystemInstance();
        if (operatingSystemInterface.isOverScan()) {
            aLastWidth = aLastWidth * operatingSystemInterface.getOverScanXPercent() / 100;
            aLastHeight = aLastHeight * operatingSystemInterface.getOverScanYPercent() / 100;
        }
        if (operatingSystemInterface.isScalable()) {
            if (this.isPortraitWH(aLastWidth, aLastHeight)) {
                if (cast(float) (aLastHeight) > this.scaleLargestTo) {
                    this.displayRatio = this.scaleLargestTo / cast(float) (aLastHeight);
                    this.ratio = cast(float) (aLastHeight) / this.scaleLargestTo;
                    stringMaker.delete_(0, stringMaker.length());
                    this.logUtil.putF(jstr(stringMaker.append(this.ADJUSTING_FOR_SCALING_IN_PORTRAIT).appendfloat(this.displayRatio)), this, this.SET_LAST_SIZE_METHOD_NAME);
                    aLastWidth = jdoubleToInt((cast(float) (aLastWidth) * this.displayRatio));
                    aLastHeight = jdoubleToInt((cast(float) (aLastHeight) * this.displayRatio));
                    this.scalableListener.scale(this.ratio);
                } else {
                    this.ratio = 1.0f;
                    this.scalableListener.scale(this.ratio);
                }
            } else {
                if (cast(float) (aLastWidth) > this.scaleLargestTo) {
                    this.displayRatio = this.scaleLargestTo / cast(float) (aLastWidth);
                    this.ratio = cast(float) (aLastWidth) / this.scaleLargestTo;
                    stringMaker.delete_(0, stringMaker.length());
                    this.logUtil.putF(jstr(stringMaker.append(this.ADJUSTING_FOR_SCALING_IN_LANDSCAPE).appendfloat(this.displayRatio)), this, this.SET_LAST_SIZE_METHOD_NAME);
                    aLastWidth = jdoubleToInt((cast(float) (aLastWidth) * this.displayRatio));
                    aLastHeight = jdoubleToInt((cast(float) (aLastHeight) * this.displayRatio));
                    this.scalableListener.scale(this.ratio);
                } else {
                    this.ratio = 1.0f;
                    this.scalableListener.scale(this.ratio);
                }
            }
        }
        stringMaker.delete_(0, stringMaker.length());
        this.logUtil.putF(jstr(stringMaker.append(this.LAST_WIDTH).appendint(aLastWidth).append(this.LAST_HEIGHT).appendint(aLastHeight)), this, this.SET_LAST_SIZE_METHOD_NAME);
        this.xOffset = aFullWidth - aLastWidth;
        this.yOffset = aFullHeight - aLastHeight;
        this.left = this.scalableListener.getLeft(this.xOffset);
        this.top = this.scalableListener.getTop(this.yOffset);
        this.full[this.WIDTH] = aFullWidth;
        this.full[this.HEIGHT] = aFullHeight;
        this.last[this.WIDTH] = aLastWidth;
        this.lastHalf[this.WIDTH] = (this.last[this.WIDTH] >> 1);
        this.last[this.HEIGHT] = aLastHeight;
        this.lastHalf[this.HEIGHT] = (this.last[this.HEIGHT] >> 1);
        SWTJOGLProcessor.getInstance().setCustom(aLastWidth, aLastHeight, this.ratio);
        this.add(this.SET_LAST_SIZE_METHOD_NAME);
    }
    

    bool isPortraitWH(int lastWidth, int lastHeight)
    {
        if (lastHeight > lastWidth) {
            return true;
        } else {
            return false;
        }
        return false;
    }
    

    bool isPortrait()
    {
        return this.isPortraitWH(this.last[this.WIDTH], this.last[this.HEIGHT]);
    }
    

    void add(string reason)
    {
        StringMaker stringMaker = new StringMaker();
        this.logUtil.putF(jstr(stringMaker.append(this.REASON).append(reason)), this, this.FIRE_METHOD_NAME);
        stringMaker.delete_(0, stringMaker.length());
        this.logUtil.putF(this.toStringAppend(stringMaker), this, this.FIRE_METHOD_NAME);
        this.list.add(jbox(reason));
    }
    

    void process()
    {
        try {
            if (this.list.size() > 0) {
                this.processForced();
            }
            this.list.clear();
        } catch (JException e) {
            PreLogUtil.putOE(this.commonStrings.EXCEPTION, this, this.FIRE_METHOD_NAME, e);
        }
    }
    

    void processForced()
    {
        try {
            SWTJOGLProcessor swtJOGLProcessor = SWTJOGLProcessor.getInstance();
            swtJOGLProcessor.clear();
            DisplayChangeEventHandler.getInstance().fireEvent(this.displayChangeEvent);
            LastDisplayChangeEventHandler.getInstance().fireEvent(this.displayChangeEvent);
            swtJOGLProcessor.onSurfaceChanged();
        } catch (JException e) {
            PreLogUtil.putOE(this.commonStrings.EXCEPTION, this, this.FIRE_METHOD_NAME, e);
        }
    }
    

    void update(Displayable displayable, string reason)
    {
        int aLastWidth = displayable.getWidth();
        int aLastHeight = displayable.getHeight();
        int aFullWidth = aLastWidth;
        int aFullHeight = aLastHeight;
        StringMaker stringMaker = new StringMaker();
        this.logUtil.putF(jstr(stringMaker.append(CommonLabels.getInstance().START_LABEL).append(reason).append(this.LAST_WIDTH).appendint(aLastWidth).append(this.LAST_HEIGHT).appendint(aLastHeight).append(this.commonSeps.SPACE).append(this.toString())), this, this.commonStrings.UPDATE);
        if (aLastWidth > 0 && aLastHeight > 0) {
            Features features = Features.getInstance();
            OpenGLFeatureFactory openGLFeatureFactory = OpenGLFeatureFactory.getInstance();
            if (!features.isDefault(openGLFeatureFactory.OPENGL) || this.last[this.WIDTH] != aLastWidth || this.last[this.HEIGHT] != aLastHeight) {
                stringMaker.delete_(0, stringMaker.length());
                this.logUtil.putF(jstr(stringMaker.append(this.UPDATE_FROM_ORIENTATION_CHANGE)), this, this.commonStrings.UPDATE);
                GenericOperatingSystem operatingSystemInterface = OperatingSystemFactory.getInstance().getOperatingSystemInstance();
                if (operatingSystemInterface.isOverScan()) {
                    aLastWidth = aLastWidth * operatingSystemInterface.getOverScanXPercent() / 100;
                    aLastHeight = aLastHeight * operatingSystemInterface.getOverScanYPercent() / 100;
                }
                if (operatingSystemInterface.isScalable()) {
                    if (this.isPortraitWH(aLastWidth, aLastHeight)) {
                        if (cast(float) (aLastHeight) > this.scaleLargestTo) {
                            this.displayRatio = this.scaleLargestTo / cast(float) (aLastHeight);
                            this.ratio = cast(float) (aLastHeight) / this.scaleLargestTo;
                            stringMaker.delete_(0, stringMaker.length());
                            this.logUtil.putF(jstr(stringMaker.append(this.ADJUSTING_FOR_SCALING_IN_PORTRAIT).appendfloat(this.displayRatio)), this, this.commonStrings.UPDATE);
                            aLastWidth = jdoubleToInt((cast(float) (aLastWidth) * this.displayRatio));
                            aLastHeight = jdoubleToInt((cast(float) (aLastHeight) * this.displayRatio));
                            this.scalableListener.scale(this.ratio);
                        } else {
                            this.ratio = 1.0f;
                            this.scalableListener.scale(this.ratio);
                        }
                    } else {
                        if (cast(float) (aLastWidth) > this.scaleLargestTo) {
                            this.displayRatio = this.scaleLargestTo / cast(float) (aLastWidth);
                            this.ratio = cast(float) (aLastWidth) / this.scaleLargestTo;
                            stringMaker.delete_(0, stringMaker.length());
                            this.logUtil.putF(jstr(stringMaker.append(this.ADJUSTING_FOR_SCALING_IN_LANDSCAPE).appendfloat(this.displayRatio)), this, this.commonStrings.UPDATE);
                            aLastWidth = jdoubleToInt((cast(float) (aLastWidth) * this.displayRatio));
                            aLastHeight = jdoubleToInt((cast(float) (aLastHeight) * this.displayRatio));
                            this.scalableListener.scale(this.ratio);
                        } else {
                            this.ratio = 1.0f;
                            this.scalableListener.scale(this.ratio);
                        }
                    }
                }
                stringMaker.delete_(0, stringMaker.length());
                this.logUtil.putF(jstr(stringMaker.append(this.UPDATE_FROM_ORIENTATION_CHANGE).append(this.LAST_WIDTH).appendint(aLastWidth).append(this.LAST_HEIGHT).appendint(aLastHeight)), this, this.commonStrings.UPDATE);
                this.xOffset = aFullWidth - aLastWidth;
                this.yOffset = aFullHeight - aLastHeight;
                this.left = this.scalableListener.getLeft(this.xOffset);
                this.top = this.scalableListener.getTop(this.yOffset);
                this.full[this.WIDTH] = aFullWidth;
                this.full[this.HEIGHT] = aFullHeight;
                this.last[this.WIDTH] = aLastWidth;
                this.lastHalf[this.WIDTH] = (this.last[this.WIDTH] >> 1);
                this.last[this.HEIGHT] = aLastHeight;
                this.lastHalf[this.HEIGHT] = (this.last[this.HEIGHT] >> 1);
                SWTJOGLProcessor.getInstance().setCustom(aLastWidth, aLastHeight, this.ratio);
                this.add(this.commonStrings.UPDATE);
            }
        }
    }
    

    override string toString()
    {
        StringMaker stringBuffer = new StringMaker();
        return this.toStringAppend(stringBuffer);
    }
    

    string toStringAppend(StringMaker stringBuffer)
    {
        stringBuffer.append(this.DISPLAY_INFO);
        stringBuffer.append(this.FULL);
        stringBuffer.append(this.commonLabels.WIDTH_LABEL);
        stringBuffer.appendint(this.full[this.WIDTH]);
        stringBuffer.append(this.commonSeps.SPACE);
        stringBuffer.append(this.FULL);
        stringBuffer.append(this.commonLabels.HEIGHT_LABEL);
        stringBuffer.appendint(this.full[this.HEIGHT]);
        stringBuffer.append(this.commonSeps.SPACE);
        stringBuffer.append(this.LAST);
        stringBuffer.append(this.commonLabels.WIDTH_LABEL);
        stringBuffer.appendint(this.last[this.WIDTH]);
        stringBuffer.append(this.commonSeps.SPACE);
        stringBuffer.append(this.LAST);
        stringBuffer.append(this.commonLabels.HEIGHT_LABEL);
        stringBuffer.appendint(this.last[this.HEIGHT]);
        stringBuffer.append(this.commonSeps.SPACE);
        stringBuffer.append(this.LAST_HALF);
        stringBuffer.append(this.commonLabels.WIDTH_LABEL);
        stringBuffer.appendint(this.lastHalf[this.WIDTH]);
        stringBuffer.append(this.commonSeps.SPACE);
        stringBuffer.append(this.LAST_HALF);
        stringBuffer.append(this.commonLabels.HEIGHT_LABEL);
        stringBuffer.appendint(this.lastHalf[this.HEIGHT]);
        stringBuffer.append(this.commonSeps.SPACE);
        stringBuffer.append((this.isPortrait() ? this.PORTRAIT : this.LANDSCAPE));
        return jstr(stringBuffer);
    }
    

    int getTop()
    {
        return this.top;
    }
    

    int getLeft()
    {
        return this.left;
    }
    

    int getLastWidth()
    {
        return this.last[this.WIDTH];
    }
    

    int getLastHeight()
    {
        return this.last[this.HEIGHT];
    }
    

    int getLastHalfWidth()
    {
        return this.lastHalf[this.WIDTH];
    }
    

    int getLastHalfHeight()
    {
        return this.lastHalf[this.HEIGHT];
    }
    

    int getCustomLastWidth()
    {
        return this.last[this.CUSTOM_WIDTH];
    }
    

    int getCustomLastHeight()
    {
        return this.last[this.CUSTOM_HEIGHT];
    }
    

    int getRawLastWidth()
    {
        return this.last[this.WIDTH];
    }
    

    int getRawLastHeight()
    {
        return this.last[this.HEIGHT];
    }
    

    void setCustom(int width, int height)
    {
        this.last[this.CUSTOM_WIDTH] = width;
        this.lastHalf[this.CUSTOM_WIDTH] = (this.last[this.CUSTOM_WIDTH] >> 1);
        this.last[this.CUSTOM_HEIGHT] = height;
        this.lastHalf[this.CUSTOM_HEIGHT] = (this.last[this.CUSTOM_HEIGHT] >> 1);
    }
    

    void setScalableListener(BaseScalable scalableListener)
    {
        this.scalableListener = scalableListener;
    }
    

    ScalableListener getScalableListener()
    {
        return this.scalableListener;
    }
    

    float getRatio()
    {
        return this.ratio;
    }
    

    float getDisplayRatio()
    {
        return this.displayRatio;
    }
    

    void setOffset(int left, int top)
    {
        this.left = left;
    }
    

    int getxOffset()
    {
        return this.xOffset;
    }
    

    int getyOffset()
    {
        return this.yOffset;
    }
}

