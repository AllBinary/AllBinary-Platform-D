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
module org_allbinary_graphics_canvas_transition_progress_LazyProgressCanvas;

import jall;
static import org_allbinary_canvas_Processor;
static import org_allbinary_graphics_color_BasicColor;
static import org_allbinary_graphics_paint_NullPaintable;
static import org_allbinary_image_ImageCacheFactory;
static import org_allbinary_graphics_canvas_transition_progress_ProgressCanvas;

class LazyProgressCanvas : org_allbinary_graphics_canvas_transition_progress_ProgressCanvas.ProgressCanvas
{
    alias Processor = org_allbinary_canvas_Processor.Processor;
    alias BasicColor = org_allbinary_graphics_color_BasicColor.BasicColor;
    alias NullPaintable = org_allbinary_graphics_paint_NullPaintable.NullPaintable;
    alias ImageCacheFactory = org_allbinary_image_ImageCacheFactory.ImageCacheFactory;
    alias ProgressCanvas = org_allbinary_graphics_canvas_transition_progress_ProgressCanvas.ProgressCanvas;
    static if (__traits(hasMember, org_allbinary_graphics_canvas_transition_progress_ProgressCanvas.ProgressCanvas, "start") && __traits(getOverloads, org_allbinary_graphics_canvas_transition_progress_ProgressCanvas.ProgressCanvas, "start").length > 0) alias start = org_allbinary_graphics_canvas_transition_progress_ProgressCanvas.ProgressCanvas.start;
    static if (__traits(hasMember, org_allbinary_graphics_canvas_transition_progress_ProgressCanvas.ProgressCanvas, "end") && __traits(getOverloads, org_allbinary_graphics_canvas_transition_progress_ProgressCanvas.ProgressCanvas, "end").length > 0) alias end = org_allbinary_graphics_canvas_transition_progress_ProgressCanvas.ProgressCanvas.end;
    static if (__traits(hasMember, org_allbinary_graphics_canvas_transition_progress_ProgressCanvas.ProgressCanvas, "inGame") && __traits(getOverloads, org_allbinary_graphics_canvas_transition_progress_ProgressCanvas.ProgressCanvas, "inGame").length > 0) alias inGame = org_allbinary_graphics_canvas_transition_progress_ProgressCanvas.ProgressCanvas.inGame;
    static if (__traits(hasMember, org_allbinary_graphics_canvas_transition_progress_ProgressCanvas.ProgressCanvas, "endFromInitialLazyLoadingComplete") && __traits(getOverloads, org_allbinary_graphics_canvas_transition_progress_ProgressCanvas.ProgressCanvas, "endFromInitialLazyLoadingComplete").length > 0) alias endFromInitialLazyLoadingComplete = org_allbinary_graphics_canvas_transition_progress_ProgressCanvas.ProgressCanvas.endFromInitialLazyLoadingComplete;
    static if (__traits(hasMember, org_allbinary_graphics_canvas_transition_progress_ProgressCanvas.ProgressCanvas, "endIfPaintedSinceStart") && __traits(getOverloads, org_allbinary_graphics_canvas_transition_progress_ProgressCanvas.ProgressCanvas, "endIfPaintedSinceStart").length > 0) alias endIfPaintedSinceStart = org_allbinary_graphics_canvas_transition_progress_ProgressCanvas.ProgressCanvas.endIfPaintedSinceStart;
    

    this(string title, BasicColor backgroundBasicColor, BasicColor foregroundBasicColor)
    {
        super(title, backgroundBasicColor, foregroundBasicColor);
    }
    

    override void start()
    {
        super.start();
        this.hasPainted = false;
    }
    

    override void end()
    {
        try {
            this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.END_METHOD_NAME);
            this.endActual();
            this.paintable = this.GAUGE_PAINTABLE;
            ImageCacheFactory.getInstance().runTask();
            ImageCacheFactory.getInstance().progressEnded();
        } catch (JException e) {
            this.logUtil.putF(this.commonStrings.EXCEPTION, this, this.commonStrings.END_METHOD_NAME);
        }
    }
    

    override void inGame()
    {
        this.inGameProcessor = Processor.getInstance();
    }
    

    override void endFromInitialLazyLoadingComplete()
    {
        super.endFromInitialLazyLoadingComplete();
        this.paintable = NullPaintable.getInstance();
    }
    

    override void endIfPaintedSinceStart()
    {
        if (this.paintable is this.GAUGE_PAINTABLE && this.hasPainted) {
            this.endFromInitialLazyLoadingComplete();
        }
    }
}

