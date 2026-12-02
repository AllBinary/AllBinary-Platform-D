// Generated Code Do Not Modify
module org_allbinary_graphics_opengles_OpenGLUtil;

import jall;
static import javax_microedition_khronos_opengles_GL10;
static import javax_microedition_lcdui_Image;
static import org_allbinary_device_LoadTextures;
static import org_allbinary_device_OpenGLESGraphics;
static import org_allbinary_graphics_canvas_transition_progress_ProgressCanvas;
static import org_allbinary_graphics_canvas_transition_progress_ProgressCanvasFactory;
static import org_allbinary_graphics_displayable_CanvasStrings;
static import org_allbinary_graphics_displayable_DisplayInfoSingleton;
static import org_allbinary_graphics_opengles_renderer_RendererStrings;
static import org_allbinary_image_PreResourceImageUtil;
static import org_allbinary_image_opengles_OpenGLESImage;
static import org_allbinary_image_opengles_OpenGLImageCache;
static import org_allbinary_image_opengles_OpenGLImageCacheFactory;
static import org_allbinary_logic_communication_log_LogUtil;
static import org_allbinary_logic_communication_log_PreLogUtil;
static import org_allbinary_string_CommonLabels;
static import org_allbinary_string_CommonStrings;
static import org_allbinary_thread_SynchObject;
static import org_allbinary_util_BasicArrayList;
static import org_allbinary_util_BasicArrayListD;
static import org_allbinary_graphics_opengles_OpenGLCapabilities;
static import org_allbinary_graphics_opengles_OpenGLLogUtil;

class OpenGLUtil : JObjectBase
{
    alias GL10 = javax_microedition_khronos_opengles_GL10.GL10;
    alias Image = javax_microedition_lcdui_Image.Image;
    alias LoadTextures = org_allbinary_device_LoadTextures.LoadTextures;
    alias OpenGLESGraphics = org_allbinary_device_OpenGLESGraphics.OpenGLESGraphics;
    alias ProgressCanvas = org_allbinary_graphics_canvas_transition_progress_ProgressCanvas.ProgressCanvas;
    alias ProgressCanvasFactory = org_allbinary_graphics_canvas_transition_progress_ProgressCanvasFactory.ProgressCanvasFactory;
    alias CanvasStrings = org_allbinary_graphics_displayable_CanvasStrings.CanvasStrings;
    alias DisplayInfoSingleton = org_allbinary_graphics_displayable_DisplayInfoSingleton.DisplayInfoSingleton;
    alias RendererStrings = org_allbinary_graphics_opengles_renderer_RendererStrings.RendererStrings;
    alias PreResourceImageUtil = org_allbinary_image_PreResourceImageUtil.PreResourceImageUtil;
    alias OpenGLESImage = org_allbinary_image_opengles_OpenGLESImage.OpenGLESImage;
    alias OpenGLImageCache = org_allbinary_image_opengles_OpenGLImageCache.OpenGLImageCache;
    alias OpenGLImageCacheFactory = org_allbinary_image_opengles_OpenGLImageCacheFactory.OpenGLImageCacheFactory;
    alias LogUtil = org_allbinary_logic_communication_log_LogUtil.LogUtil;
    alias PreLogUtil = org_allbinary_logic_communication_log_PreLogUtil.PreLogUtil;
    alias CommonLabels = org_allbinary_string_CommonLabels.CommonLabels;
    alias CommonStrings = org_allbinary_string_CommonStrings.CommonStrings;
    alias SynchObject = org_allbinary_thread_SynchObject.SynchObject;
    alias BasicArrayList = org_allbinary_util_BasicArrayList.BasicArrayList;
    alias BasicArrayListD = org_allbinary_util_BasicArrayListD.BasicArrayListD;
    alias OpenGLCapabilities = org_allbinary_graphics_opengles_OpenGLCapabilities.OpenGLCapabilities;
    alias OpenGLLogUtil = org_allbinary_graphics_opengles_OpenGLLogUtil.OpenGLLogUtil;
    LogUtil logUtil;
    private CommonStrings commonStrings;
    private RendererStrings renderStrings;
    CanvasStrings canvasStrings;
    DisplayInfoSingleton displayInfoSingleton;
    private PreResourceImageUtil preResourceImageUtil;
    private SynchObject lockObject;
    private SynchObject anyType;
    private BasicArrayList list;
    BasicArrayList runnableList;
    private bool created = false;
    private bool surfaceCreatedAndInitialized = false;
    private static __gshared OpenGLUtil jcell_instance;
    private static ref OpenGLUtil instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new OpenGLUtil();
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_OpenGLUtil()
{
    this.logUtil = LogUtil.getInstance();
    this.commonStrings = CommonStrings.getInstance();
    this.renderStrings = RendererStrings.getInstance();
    this.canvasStrings = CanvasStrings.getInstance();
    this.displayInfoSingleton = DisplayInfoSingleton.getInstance();
    this.preResourceImageUtil = PreResourceImageUtil.getInstance();
    this.lockObject = new SynchObject();
    this.anyType = new SynchObject();
    this.list = new BasicArrayListD();
    this.runnableList = new BasicArrayListD();
}

this()
{
    this.jfields_OpenGLUtil();
}
    

    static OpenGLUtil getInstance()
    {
        return OpenGLUtil.instance;
    }
    

    void onSurfaceCreated(GL10 gl)
    {
        try {
            if (!this.created) {
                this.created = true;
                PreLogUtil.put(CommonLabels.getInstance().START_LABEL ~ jstr(OpenGLCapabilities.getInstance()), this, this.renderStrings.ON_SURFACE_CREATED);
            }
        } catch (JException e) {
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.renderStrings.ON_SURFACE_CREATED, e);
        }
    }
    

    void onSurfaceCreated(GL10 gl, LoadTextures loadTextures)
    {
        try {
            loadTextures.load(gl);
            OpenGLLogUtil.getInstance().logError(gl);
        } catch (JException e) {
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.renderStrings.ON_SURFACE_CREATED, e);
        }
    }
    

    void onSurfaceChanged(GL10 gl, OpenGLESGraphics graphics)
    {
        if (!this.surfaceCreatedAndInitialized) {
            graphics.init_();
            this.surfaceCreatedAndInitialized = true;
        }
        graphics.update();
        ProgressCanvas progressCanvas = ProgressCanvasFactory.getInstance();
        progressCanvas.update(graphics);
        (jcast!(OpenGLImageCache)(OpenGLImageCacheFactory.getInstance())).update(gl);
        this.processRunnables();
        this.set(gl);
    }
    

    Image addImage(Image image)
    {
        Image encapsulateImage = this.preResourceImageUtil.encapsulate(image);
        if (encapsulateImage !is image) {
            {
                this.list.add(encapsulateImage);
            }
            return encapsulateImage;
        }
        return image;
    }
    

    void clear()
    {
        {
            this.list.clear();
        }
    }
    

    void addRunnable(Runnable runnable)
    {
        {
            if (!this.runnableList.contains(runnable)) {
                this.runnableList.add(runnable);
                this.displayInfoSingleton.add(this.canvasStrings.SCALED_IMAGES);
            }
        }
    }
    

    private void processRunnables()
    {
        {
            Runnable runnable;
            int size = this.runnableList.size();
            for (int index = 0; index < size; index++) {
                runnable = jcast!(Runnable)(this.runnableList.get(index));
                runnable.run();
            }
            this.runnableList.clear();
        }
    }
    

    private void set(GL10 gl)
    {
        int size = this.list.size();
        OpenGLESImage image;
        for (int index2 = 0; index2 < size; index2++) {
            image = jcast!(OpenGLESImage)(this.list.get(index2));
            image.set(gl);
        }
    }
}

