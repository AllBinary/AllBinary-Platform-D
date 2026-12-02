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
module org_allbinary_image_ImageCache;

import jall;
static import java_io_InputStream;
static import javax_microedition_lcdui_Image;
static import javax_microedition_lcdui_NullImage;
static import org_allbinary_J2MEUtil;
static import org_allbinary_TsUtil;
static import org_allbinary_animation_image_LazyImageRotationAnimation;
static import org_allbinary_canvas_GameGlobalsFactory;
static import org_allbinary_canvas_Processor;
static import org_allbinary_logic_communication_log_LogUtil;
static import org_allbinary_string_CommonStrings;
static import org_allbinary_logic_string_StringMaker;
static import org_allbinary_data_resource_ResourceUtil;
static import org_allbinary_game_canvas_ABToGBUtil;
static import org_allbinary_game_displayable_canvas_AllBinaryGameCanvas;
static import org_allbinary_game_gd_resource_GDLazyResources;
static import org_allbinary_game_gd_resource_GDResources;
static import org_allbinary_graphics_canvas_transition_progress_ProgressCanvas;
static import org_allbinary_graphics_canvas_transition_progress_ProgressCanvasFactory;
static import org_allbinary_string_CommonSeps;
static import org_allbinary_logic_string_StringUtil;
static import org_allbinary_system_Memory;
static import org_allbinary_thread_BaseImageLoadingProcessor;
static import org_allbinary_thread_ConcurrentImageLoadingProcessor;
static import org_allbinary_thread_SynchObject;
static import org_allbinary_util_BasicArrayList;
static import org_allbinary_util_BasicArrayListD;
static import org_allbinary_image_ImageCacheBase;
static import org_allbinary_image_ImageFactory;

class ImageCache : org_allbinary_image_ImageCacheBase.ImageCacheBase
{
    alias InputStream = java_io_InputStream.InputStream;
    alias Image = javax_microedition_lcdui_Image.Image;
    alias NullImage = javax_microedition_lcdui_NullImage.NullImage;
    alias J2MEUtil = org_allbinary_J2MEUtil.J2MEUtil;
    alias TsUtil = org_allbinary_TsUtil.TsUtil;
    alias LazyImageRotationAnimation = org_allbinary_animation_image_LazyImageRotationAnimation.LazyImageRotationAnimation;
    alias GameGlobalsFactory = org_allbinary_canvas_GameGlobalsFactory.GameGlobalsFactory;
    alias Processor = org_allbinary_canvas_Processor.Processor;
    alias LogUtil = org_allbinary_logic_communication_log_LogUtil.LogUtil;
    alias CommonStrings = org_allbinary_string_CommonStrings.CommonStrings;
    alias StringMaker = org_allbinary_logic_string_StringMaker.StringMaker;
    alias ResourceUtil = org_allbinary_data_resource_ResourceUtil.ResourceUtil;
    alias ABToGBUtil = org_allbinary_game_canvas_ABToGBUtil.ABToGBUtil;
    alias AllBinaryGameCanvas = org_allbinary_game_displayable_canvas_AllBinaryGameCanvas.AllBinaryGameCanvas;
    alias GDLazyResources = org_allbinary_game_gd_resource_GDLazyResources.GDLazyResources;
    alias GDResources = org_allbinary_game_gd_resource_GDResources.GDResources;
    alias ProgressCanvas = org_allbinary_graphics_canvas_transition_progress_ProgressCanvas.ProgressCanvas;
    alias ProgressCanvasFactory = org_allbinary_graphics_canvas_transition_progress_ProgressCanvasFactory.ProgressCanvasFactory;
    alias CommonSeps = org_allbinary_string_CommonSeps.CommonSeps;
    alias StringUtil = org_allbinary_logic_string_StringUtil.StringUtil;
    alias Memory = org_allbinary_system_Memory.Memory;
    alias BaseImageLoadingProcessor = org_allbinary_thread_BaseImageLoadingProcessor.BaseImageLoadingProcessor;
    alias ConcurrentImageLoadingProcessor = org_allbinary_thread_ConcurrentImageLoadingProcessor.ConcurrentImageLoadingProcessor;
    alias SynchObject = org_allbinary_thread_SynchObject.SynchObject;
    alias BasicArrayList = org_allbinary_util_BasicArrayList.BasicArrayList;
    alias BasicArrayListD = org_allbinary_util_BasicArrayListD.BasicArrayListD;
    alias ImageCacheBase = org_allbinary_image_ImageCacheBase.ImageCacheBase;
    alias ImageFactory = org_allbinary_image_ImageFactory.ImageFactory;
    private TsUtil tsUtil;
    private BaseImageLoadingProcessor concurrentImageLoadingProcessor;
    CommonStrings commonStrings;
    CommonSeps commonSeps;
    ResourceUtil resourceUtil;
    private GameGlobalsFactory gameGlobalsFactory;
    private GDResources gdResources;
    BasicArrayList loadNowList;
    BasicArrayList loadSoonList;
    BasicArrayList loadList;
    BasicArrayList loadAfterList;
    private SynchObject lock;
    private bool firstTime = true;
    private int totalLoaded = 0;
    bool progressEnded_jfield = false;
    bool hasAnyLazyAnimationFactories = false;
    private Processor processor;
    private Processor endProcessor;
    private string LOAD_IMAGE_FOR_ANIMATION = "Load Image Animation";
    private static __gshared ImageCache jcell_NULL_IMAGE_CACHE;
    static ref ImageCache NULL_IMAGE_CACHE() { jclinit(); return jcell_NULL_IMAGE_CACHE; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_NULL_IMAGE_CACHE = new ImageCache();
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_ImageCache()
{
    this.tsUtil = TsUtil.getInstance();
    this.concurrentImageLoadingProcessor = new ConcurrentImageLoadingProcessor(this);
    this.commonStrings = CommonStrings.getInstance();
    this.commonSeps = CommonSeps.getInstance();
    this.resourceUtil = ResourceUtil.getInstance();
    this.gameGlobalsFactory = GameGlobalsFactory.getInstance();
    this.gdResources = GDResources.getInstance();
    this.loadNowList = new BasicArrayListD();
    this.loadSoonList = new BasicArrayListD();
    this.loadList = new BasicArrayListD();
    this.loadAfterList = new BasicArrayListD();
    this.lock = new SynchObject();
    this.processor = new ImageCache.FirstProcessor();
    this.endProcessor = Processor.getInstance();
}
    static if (__traits(hasMember, org_allbinary_image_ImageCacheBase.ImageCacheBase, "init_") && __traits(getOverloads, org_allbinary_image_ImageCacheBase.ImageCacheBase, "init_").length > 0) alias init_ = org_allbinary_image_ImageCacheBase.ImageCacheBase.init_;
    static if (__traits(hasMember, org_allbinary_image_ImageCacheBase.ImageCacheBase, "get") && __traits(getOverloads, org_allbinary_image_ImageCacheBase.ImageCacheBase, "get").length > 0) alias get = org_allbinary_image_ImageCacheBase.ImageCacheBase.get;
    static if (__traits(hasMember, org_allbinary_image_ImageCacheBase.ImageCacheBase, "getWithKey") && __traits(getOverloads, org_allbinary_image_ImageCacheBase.ImageCacheBase, "getWithKey").length > 0) alias getWithKey = org_allbinary_image_ImageCacheBase.ImageCacheBase.getWithKey;
    static if (__traits(hasMember, org_allbinary_image_ImageCacheBase.ImageCacheBase, "createImageFromInputStream") && __traits(getOverloads, org_allbinary_image_ImageCacheBase.ImageCacheBase, "createImageFromInputStream").length > 0) alias createImageFromInputStream = org_allbinary_image_ImageCacheBase.ImageCacheBase.createImageFromInputStream;
    static if (__traits(hasMember, org_allbinary_image_ImageCacheBase.ImageCacheBase, "initProgress") && __traits(getOverloads, org_allbinary_image_ImageCacheBase.ImageCacheBase, "initProgress").length > 0) alias initProgress = org_allbinary_image_ImageCacheBase.ImageCacheBase.initProgress;
    

    this()
    {
        this.jfields_ImageCache();
    }
    

    void firstProcess()
    {
        LogUtil logUtil = LogUtil.getInstance();
        bool isHTML = J2MEUtil.isHTML();
        if (isHTML) {
            this.processor = Processor.getInstance();
            this.endProcessor = new ImageCache.HTMLEndProcessor();
        } else {
            this.processor = new ImageCache.NotHTMLProcessor();
            this.endProcessor = new ImageCache.NotHTMLEndProcessor();
            try {
                this.runTask();
            } catch (JException e) {
                logUtil.putF(this.commonStrings.EXCEPTION, this, this.commonStrings.END_METHOD_NAME);
            }
        }
    }
    

    void addListener(JObject renderer)
    {
    }
    

    void waitForLoadNow()
    {
        if (this.firstTime) {
            ABToGBUtil abToGBUtil = ABToGBUtil.getInstance();
            AllBinaryGameCanvas abCanvas = jcast!(AllBinaryGameCanvas)(abToGBUtil.abCanvas);
            while (this.loadNowList.isEmpty() && (!abCanvas.isInitialized() || (abCanvas.isInitialized() && this.hasAnyLazyAnimationFactories)) && !this.progressEnded_jfield) {
                Thread.sleep(120);
            }
            this.firstTime = false;
        }
    }
    

    void loadImageForAnimation()
    {
        LazyImageRotationAnimation lazyImageRotationAnimation = null;
        {
            if (this.loadNowList.isEmpty()) {
                this.endProcessor.process();
                if (this.loadSoonList.isEmpty()) {
                    if (this.loadAfterList.isEmpty()) {
                        if (this.firstTime) {
                        } else if (this.gameGlobalsFactory.newCanvas) {
                        } else {
                            this.loadNextImage();
                        }
                        return;
                    } else {
                        lazyImageRotationAnimation = jcast!(LazyImageRotationAnimation)(this.loadAfterList.get(0));
                        if (this.loadImageForLazyAnimation(lazyImageRotationAnimation)) {
                            this.loadAfterList.remove(lazyImageRotationAnimation);
                        }
                    }
                } else {
                    lazyImageRotationAnimation = jcast!(LazyImageRotationAnimation)(this.loadSoonList.get(0));
                    if (this.loadImageForLazyAnimation(lazyImageRotationAnimation)) {
                        this.loadSoonList.remove(lazyImageRotationAnimation);
                    }
                }
                return;
            }
            lazyImageRotationAnimation = jcast!(LazyImageRotationAnimation)(this.loadNowList.get(0));
        }
        if (this.loadImageForLazyAnimation(lazyImageRotationAnimation)) {
            {
                this.loadNowList.remove(lazyImageRotationAnimation);
            }
            if (lazyImageRotationAnimation.layoutIndex != 0) {
                BasicArrayList list = this.getAssociated(lazyImageRotationAnimation);
                {
                    int size = list.size();
                    if (size > 0) {
                        this.loadSoonList.addAllList(list);
                    }
                }
            }
            ProgressCanvas progressCanvas = ProgressCanvasFactory.getInstance();
            bool isHTML = J2MEUtil.isHTML();
            if (this.loadNowList.isEmpty() && (!isHTML || this.firstTime)) {
                progressCanvas.endFromInitialLazyLoadingComplete();
            } else {
                if (this.totalLoaded % 10 == 0) {
                    progressCanvas.addNormalPortion(1, this.LOAD_IMAGE_FOR_ANIMATION);
                }
            }
        }
    }
    

    void loadImages()
    {
        while (!this.loadList.isEmpty() || !this.loadNowList.isEmpty()) {
            this.loadImageForAnimations();
            this.loadNextImage();
        }
    }
    

    void loadImageForAnimations()
    {
        while (!this.loadNowList.isEmpty()) {
            this.loadImageForAnimation();
        }
    }
    

    void loadRemainingAnimations()
    {
        while (!this.loadAfterList.isEmpty() || !this.loadNowList.isEmpty()) {
            while (!this.loadNowList.isEmpty()) {
                this.loadImageForAnimation();
            }
            LazyImageRotationAnimation lazyImageRotationAnimation = null;
            {
                if (!this.loadAfterList.isEmpty()) {
                    lazyImageRotationAnimation = jcast!(LazyImageRotationAnimation)(this.loadAfterList.removeAt(0));
                }
            }
            if (lazyImageRotationAnimation !is null) {
                this.loadImageForLazyAnimation(lazyImageRotationAnimation);
            }
        }
    }
    

    private bool loadImageForLazyAnimation(LazyImageRotationAnimation lazyImageRotationAnimation)
    {
        Image image = lazyImageRotationAnimation.animationInterfaceFactoryInterface.getImage();
        if (this.loadImage(image)) {
            lazyImageRotationAnimation.setRealAnimation();
            return true;
        }
        return false;
    }
    

    private void loadNextImage()
    {
        Image image = null;
        {
            if (this.loadList.size() == 0) {
                return;
            }
            image = jcast!(Image)(this.loadList.removeAt(0));
        }
        this.loadImage(image);
    }
    

    private bool loadImage(Image image)
    {
        if (image.isReady()) {
            return true;
        } else {
            if (image.getImage() !is null) {
                if (image.setReady()) {
                    if (image.isReady()) {
                        this.totalLoaded++;
                        return true;
                    }
                }
            } else {
                string key = image.getName();
                Image image2 = this.creatImage(key);
                if (image2.isReady()) {
                    this.init_(image, image2);
                    return true;
                } else {
                    image.setImage(image2.getImage());
                }
            }
        }
        return false;
    }
    

    void init_(Image image, Image image2)
    {
        image.init_(image2.getImage());
    }
    

    Image creatImage(string key)
    {
        InputStream inputStream = this.resourceUtil.getResourceAsStream(key);
        Image image = ImageFactory.getInstance().createImageFromInputStream(inputStream);
        image.setName(key);
        return image;
    }
    

    override Image get(string caller, int width, int height)
    {
        int foundIndex = this.getIndexWH(width, height);
        Image image = this.getFromAvailable(foundIndex, width, height);
        if (image is NullImage.NULL_IMAGE) {
            this.volume += width * height;
            if (this.volume > 32000) {
                this.tsUtil.gc();
                this.volume = 0;
            }
            image = this.createImage(caller, width, height);
            if (this.nextIndex > cast(int) this.widths.length - 1) {
                if (foundIndex == -1) {
                    foundIndex = this.nextIndex;
                    this.widths[this.nextIndex] = width;
                    this.heights[this.nextIndex] = height;
                    this.nextIndex++;
                }
                this.listOfList[foundIndex].add(image);
            }
        }
        return image;
    }
    

    override Image getWithKey(JObject key)
    {
        Image image = this.getImage(key);
        if (image is NullImage.NULL_IMAGE) {
            InputStream inputStream = null;
            try {
                image = this.createImageFromInputStream(key, inputStream);
            } catch (JException e) {
                this.logUtil.put("Exception: Trying Again After GC", this, this.commonStrings.GET, e);
                this.logUtil.putF(jstr(new StringMaker().append("InputStream: ").append(StringUtil.getInstance().toString(inputStream))), this, this.commonStrings.GET);
                this.tsUtil.gc();
                this.tsUtil.gc();
                this.logUtil.putF(Memory.getInfo(), this, this.commonStrings.GET);
                Thread.sleep(100);
                image = this.createImageFromInputStream(key, inputStream);
            }
            this.hashtable.put(key, image);
        }
        return image;
    }
    

    int getIndex(JObject key)
    {
        GDResources gdResources = GDResources.getInstance();
        string[] resourceStringArray = gdResources.resourceStringArray;
        int size = cast(int) resourceStringArray.length;
        for (int index = 0; index < size; index++) {
            if (resourceStringArray[index] is key) {
                return index;
            }
        }
        this.logUtil.putF(jstr(new StringMaker().append("unable to find key: ").append(StringUtil.getInstance().toString(key))), this, this.commonStrings.RUN);
        throw jthrowable(new JRuntimeException());
    }
    

    override Image createImageFromInputStream(JObject key, InputStream inputStream)
    {
        GDLazyResources gdLazyResources = GDLazyResources.getInstance();
        string[] resourceStringArray = gdLazyResources.requiredResourcesBeforeLoadingArray;
        int size = cast(int) resourceStringArray.length;
        for (int index = 0; index < size; index++) {
            if (key is resourceStringArray[index]) {
                return this.creatImage(jstringOf(key));
            }
        }
        this.runTask();
        int index = this.getIndex(key);
        int width = gdLazyResources.imageResourceWidthArray[index];
        int height = gdLazyResources.imageResourceHeightArray[index];
        Image image = this.createImageLater(jstringOf(key), width, height);
        {
            this.loadList.add(image);
        }
        return image;
    }
    

    Image createImageLater(string key, int width, int height)
    {
        return Image.createImageLater(key, width, height);
    }
    

    BasicArrayList getAssociated(LazyImageRotationAnimation lazyImageRotationAnimation)
    {
        BasicArrayList list = new BasicArrayListD();
        {
            LazyImageRotationAnimation lazyImageRotationAnimation2 = null;
            int size = this.loadAfterList.size();
            for (int index = 0; index < size; index++) {
                lazyImageRotationAnimation2 = jcast!(LazyImageRotationAnimation)(this.loadAfterList.get(index));
                if (lazyImageRotationAnimation2.instanceId == lazyImageRotationAnimation.instanceId) {
                    list.add(lazyImageRotationAnimation2);
                }
            }
            int size2 = list.size();
            for (int index = 0; index < size2; index++) {
                this.loadAfterList.remove(list.get(index));
            }
        }
        return list;
    }
    

    void add(LazyImageRotationAnimation lazyImageRotationAnimation)
    {
        {
            this.loadAfterList.add(lazyImageRotationAnimation);
        }
    }
    

    void insertFirst(LazyImageRotationAnimation lazyImageRotationAnimation)
    {
        if (this.loadNowList.contains(lazyImageRotationAnimation)) {
        } else {
            {
                this.loadNowList.add(lazyImageRotationAnimation);
                this.loadAfterList.remove(lazyImageRotationAnimation);
            }
        }
        this.runTask();
    }
    

    void progressEnded()
    {
        this.progressEnded_jfield = true;
    }
    

    void runTask()
    {
        this.processor.process();
    }
    

    override void initProgress()
    {
        if (this.firstTime) {
            this.firstTime = false;
        }
    }
    

    bool isLazy()
    {
        return true;
    }

    class NotHTMLProcessor : org_allbinary_canvas_Processor.Processor
    {
        static if (__traits(hasMember, org_allbinary_canvas_Processor.Processor, "process") && __traits(getOverloads, org_allbinary_canvas_Processor.Processor, "process").length > 0) alias process = org_allbinary_canvas_Processor.Processor.process;
        

        override void process()
        {
            concurrentImageLoadingProcessor.runTask();
        }
    }

    class NotHTMLEndProcessor : org_allbinary_canvas_Processor.Processor
    {
        static if (__traits(hasMember, org_allbinary_canvas_Processor.Processor, "process") && __traits(getOverloads, org_allbinary_canvas_Processor.Processor, "process").length > 0) alias process = org_allbinary_canvas_Processor.Processor.process;
        

        override void process()
        {
            ProgressCanvas progressCanvas = ProgressCanvasFactory.getInstance();
            progressCanvas.endIfPaintedSinceStart();
        }
    }

    class HTMLEndProcessor : org_allbinary_canvas_Processor.Processor
    {
        static if (__traits(hasMember, org_allbinary_canvas_Processor.Processor, "process") && __traits(getOverloads, org_allbinary_canvas_Processor.Processor, "process").length > 0) alias process = org_allbinary_canvas_Processor.Processor.process;
        

        override void process()
        {
            int size = gdResources.currentLayoutRequiredTotal;
            if (size == 0) {
                ProgressCanvas progressCanvas = ProgressCanvasFactory.getInstance();
                progressCanvas.endIfPaintedSinceStart();
            } else if (totalLoaded > size / 12) {
                ProgressCanvas progressCanvas = ProgressCanvasFactory.getInstance();
                progressCanvas.endIfPaintedSinceStart();
                endProcessor = new ImageCache.NotHTMLEndProcessor();
            }
        }
    }

    class FirstProcessor : org_allbinary_canvas_Processor.Processor
    {
        static if (__traits(hasMember, org_allbinary_canvas_Processor.Processor, "process") && __traits(getOverloads, org_allbinary_canvas_Processor.Processor, "process").length > 0) alias process = org_allbinary_canvas_Processor.Processor.process;
        

        override void process()
        {
            this.outer.firstProcess();
        }
    }
}

