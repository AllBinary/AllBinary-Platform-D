/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2022 AllBinary 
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
module org_allbinary_thread_ConcurrentImageLoadingProcessor;

import jall;
static import org_allbinary_graphics_canvas_transition_progress_ProgressCanvas;
static import org_allbinary_graphics_canvas_transition_progress_ProgressCanvasFactory;
static import org_allbinary_image_ImageCache;
static import org_allbinary_logic_communication_log_LogUtil;
static import org_allbinary_string_CommonStrings;
static import org_allbinary_thread_BaseImageLoadingProcessor;
static import org_allbinary_thread_ABRunnable;
static import org_allbinary_thread_ImageThreadPool;

class ConcurrentImageLoadingProcessor : org_allbinary_thread_BaseImageLoadingProcessor.BaseImageLoadingProcessor
{
    alias ProgressCanvas = org_allbinary_graphics_canvas_transition_progress_ProgressCanvas.ProgressCanvas;
    alias ProgressCanvasFactory = org_allbinary_graphics_canvas_transition_progress_ProgressCanvasFactory.ProgressCanvasFactory;
    alias ImageCache = org_allbinary_image_ImageCache.ImageCache;
    alias LogUtil = org_allbinary_logic_communication_log_LogUtil.LogUtil;
    alias CommonStrings = org_allbinary_string_CommonStrings.CommonStrings;
    alias BaseImageLoadingProcessor = org_allbinary_thread_BaseImageLoadingProcessor.BaseImageLoadingProcessor;
    alias ABRunnable = org_allbinary_thread_ABRunnable.ABRunnable;
    alias ImageThreadPool = org_allbinary_thread_ImageThreadPool.ImageThreadPool;
    LogUtil logUtil;
    private ABRunnable runnable;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_ConcurrentImageLoadingProcessor()
{
    this.logUtil = LogUtil.getInstance();
}
    static if (__traits(hasMember, org_allbinary_thread_BaseImageLoadingProcessor.BaseImageLoadingProcessor, "runTask") && __traits(getOverloads, org_allbinary_thread_BaseImageLoadingProcessor.BaseImageLoadingProcessor, "runTask").length > 0) alias runTask = org_allbinary_thread_BaseImageLoadingProcessor.BaseImageLoadingProcessor.runTask;
    

    this(ImageCache imageCache)
    {
        this.jfields_ConcurrentImageLoadingProcessor();
        this.runnable = new ConcurrentImageLoadingProcessor.ImageCacheRunnable(imageCache);
    }
    

    override void runTask()
    {
        if (!this.runnable.isRunning()) {
            ImageThreadPool.getInstance().runTask(this.runnable);
        }
    }

    class ImageCacheRunnable : org_allbinary_thread_ABRunnable.ABRunnable
    {
        private ImageCache imageCache;
        static if (__traits(hasMember, org_allbinary_thread_ABRunnable.ABRunnable, "run") && __traits(getOverloads, org_allbinary_thread_ABRunnable.ABRunnable, "run").length > 0) alias run = org_allbinary_thread_ABRunnable.ABRunnable.run;
        

        this(ImageCache imageCache)
        {
            this.imageCache = imageCache;
        }
        

        override void run()
        {
            LogUtil logUtil = LogUtil.getInstance();
            try {
                this.setRunning(true);
                this.imageCache.waitForLoadNow();
                this.imageCache.loadImages();
                this.imageCache.loadRemainingAnimations();
                this.setRunning(false);
                ProgressCanvas progressCanvas = ProgressCanvasFactory.getInstance();
                if (!progressCanvas.inProgress) {
                    progressCanvas.endFromInitialLazyLoadingComplete();
                }
            } catch (JException e) {
                this.setRunning(false);
                CommonStrings commonStrings = CommonStrings.getInstance();
                logUtil.put(commonStrings.EXCEPTION, this, commonStrings.RUN, e);
            }
        }
    }
}

