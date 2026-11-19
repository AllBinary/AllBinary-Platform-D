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
module org_allbinary_thread_ThreadFactoryUtil;

import jall;
static import org_allbinary_J2MEUtil;
static import org_allbinary_canvas_RunnableCanvas;
static import org_allbinary_game_displayable_canvas_AllBinaryGameCanvas;
static import org_allbinary_game_displayable_canvas_DemoCanvas;
static import org_allbinary_game_displayable_canvas_GameCanvasRunnableInterface;
static import org_allbinary_game_displayable_canvas_RunnableCanvasSingleThreadStartRunnable;
static import org_allbinary_logic_communication_log_LogUtil;
static import org_allbinary_logic_communication_log_PreLogUtil;
static import org_allbinary_logic_string_StringMaker;
static import org_allbinary_logic_string_StringUtil;
static import org_allbinary_string_CommonStrings;
static import org_allbinary_thread_ABRunnable;
static import org_allbinary_thread_PrimaryThreadPool;
static import org_allbinary_thread_ThreadPool;

class ThreadFactoryUtil : JObjectBase
{
    alias J2MEUtil = org_allbinary_J2MEUtil.J2MEUtil;
    alias RunnableCanvas = org_allbinary_canvas_RunnableCanvas.RunnableCanvas;
    alias AllBinaryGameCanvas = org_allbinary_game_displayable_canvas_AllBinaryGameCanvas.AllBinaryGameCanvas;
    alias DemoCanvas = org_allbinary_game_displayable_canvas_DemoCanvas.DemoCanvas;
    alias GameCanvasRunnableInterface = org_allbinary_game_displayable_canvas_GameCanvasRunnableInterface.GameCanvasRunnableInterface;
    alias RunnableCanvasSingleThreadStartRunnable = org_allbinary_game_displayable_canvas_RunnableCanvasSingleThreadStartRunnable.RunnableCanvasSingleThreadStartRunnable;
    alias LogUtil = org_allbinary_logic_communication_log_LogUtil.LogUtil;
    alias PreLogUtil = org_allbinary_logic_communication_log_PreLogUtil.PreLogUtil;
    alias StringMaker = org_allbinary_logic_string_StringMaker.StringMaker;
    alias StringUtil = org_allbinary_logic_string_StringUtil.StringUtil;
    alias CommonStrings = org_allbinary_string_CommonStrings.CommonStrings;
    alias ABRunnable = org_allbinary_thread_ABRunnable.ABRunnable;
    alias PrimaryThreadPool = org_allbinary_thread_PrimaryThreadPool.PrimaryThreadPool;
    alias ThreadPool = org_allbinary_thread_ThreadPool.ThreadPool;
    LogUtil logUtil;
    private static __gshared ThreadFactoryUtil jcell_instance;
    private static ref ThreadFactoryUtil instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new ThreadFactoryUtil();
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_ThreadFactoryUtil()
{
    this.logUtil = LogUtil.getInstance();
}

this()
{
    this.jfields_ThreadFactoryUtil();
}
    

    static ThreadFactoryUtil getInstance()
    {
        return ThreadFactoryUtil.instance;
    }
    

    Thread getInstanceGameCanvasRunnable(GameCanvasRunnableInterface runnable)
    {
        return this.getInstanceType(runnable, runnable.getType());
    }
    

    Thread getInstanceForRunnable(ABRunnable runnable)
    {
        return this.getInstanceType(runnable, runnable.getType());
    }
    

    private Thread getInstanceType(Runnable runnable, int type)
    {
        CommonStrings commonStrings = CommonStrings.getInstance();
        if (J2MEUtil.isHTML()) {
            if (type == DemoCanvas.TYPE || type == AllBinaryGameCanvas.TYPE) {
                RunnableCanvasSingleThreadStartRunnable demoGameSingleThreadStartRunnable = new RunnableCanvasSingleThreadStartRunnable(jcast!(RunnableCanvas)(runnable));
                PreLogUtil.put(jstr(new StringMaker().append("Using Pseudo Thread for DemoCanvas/AllBinaryGameCanvas under PlayN/HTML5: ").append(StringUtil.getInstance().toString(runnable))), this, commonStrings.CONSTRUCTOR);
                ThreadPool primaryThreadPool = PrimaryThreadPool.getInstance();
                primaryThreadPool.runTask(demoGameSingleThreadStartRunnable);
            } else {
                PreLogUtil.put(jstr(new StringMaker().append("Using Pseudo Thread for Runnable under PlayN/HTML5: ").append(StringUtil.getInstance().toString(runnable))), this, commonStrings.CONSTRUCTOR);
                ThreadPool primaryThreadPool = PrimaryThreadPool.getInstance();
                primaryThreadPool.runTask(runnable);
            }
        }
        Thread thread = new Thread(runnable, jstr(runnable));
        this.logUtil.putF(jstr(thread), this, commonStrings.CONSTRUCTOR);
        return thread;
    }
    

    void start(Thread thread)
    {
        thread.start();
    }
}

