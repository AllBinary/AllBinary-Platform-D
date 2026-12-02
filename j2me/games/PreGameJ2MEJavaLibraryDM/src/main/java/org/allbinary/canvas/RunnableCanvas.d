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
module org_allbinary_canvas_RunnableCanvas;

import jall;
static import javax_microedition_lcdui_CommandListener;
static import org_allbinary_TsUtil;
static import org_allbinary_game_displayable_canvas_NullWaitGameRunnable;
static import org_allbinary_graphics_displayable_MyCanvas;
static import org_allbinary_logic_ABSystemWrapper;
static import org_allbinary_logic_NullUtil;
static import org_allbinary_logic_StdUtil;
static import org_allbinary_logic_string_StringMaker;
static import org_allbinary_logic_string_StringUtil;
static import org_allbinary_string_CommonLabels;
static import org_allbinary_string_CommonStrings;
static import org_allbinary_thread_NullThread;
static import org_allbinary_thread_RunnableInterface;
static import org_allbinary_thread_ThreadObjectUtil;
static import org_allbinary_time_TimeDelayHelper;
static import org_allbinary_util_BasicArrayList;
static import org_allbinary_canvas_Processor;
static import org_allbinary_canvas_RunnableCanvasRefreshHelper;

class RunnableCanvas : org_allbinary_graphics_displayable_MyCanvas.MyCanvas, org_allbinary_thread_RunnableInterface.RunnableInterface
{
    alias CommandListener = javax_microedition_lcdui_CommandListener.CommandListener;
    alias TsUtil = org_allbinary_TsUtil.TsUtil;
    alias NullWaitGameRunnable = org_allbinary_game_displayable_canvas_NullWaitGameRunnable.NullWaitGameRunnable;
    alias MyCanvas = org_allbinary_graphics_displayable_MyCanvas.MyCanvas;
    alias ABSystemWrapper = org_allbinary_logic_ABSystemWrapper.ABSystemWrapper;
    alias NullUtil = org_allbinary_logic_NullUtil.NullUtil;
    alias StdUtil = org_allbinary_logic_StdUtil.StdUtil;
    alias StringMaker = org_allbinary_logic_string_StringMaker.StringMaker;
    alias StringUtil = org_allbinary_logic_string_StringUtil.StringUtil;
    alias CommonLabels = org_allbinary_string_CommonLabels.CommonLabels;
    alias CommonStrings = org_allbinary_string_CommonStrings.CommonStrings;
    alias NullThread = org_allbinary_thread_NullThread.NullThread;
    alias RunnableInterface = org_allbinary_thread_RunnableInterface.RunnableInterface;
    alias ThreadObjectUtil = org_allbinary_thread_ThreadObjectUtil.ThreadObjectUtil;
    alias TimeDelayHelper = org_allbinary_time_TimeDelayHelper.TimeDelayHelper;
    alias BasicArrayList = org_allbinary_util_BasicArrayList.BasicArrayList;
    alias Processor = org_allbinary_canvas_Processor.Processor;
    alias RunnableCanvasRefreshHelper = org_allbinary_canvas_RunnableCanvasRefreshHelper.RunnableCanvasRefreshHelper;
    NullUtil nullUtil;
    StdUtil stdUtil;
    ABSystemWrapper systemWrapper;
    TsUtil tsUtil;
    private Thread thread;
    private Thread currentThread;
    private bool running;
    TimeDelayHelper loopTimeHelper;
    Processor runnableCanvasRefreshHelper;
    CommonLabels commonLabels;
    ThreadObjectUtil threadObjectUtil;
    string SET_RUNNING = "setRunning";
    private string IS_RUNNING = "isRunning";
    private string THREAD = "Thread: ";
    private string NOT_EQUAL = " != ";
    private string PAUSE_SLEEP = "pause sleep";
    private string START_PAUSE = "start pause - game thread sleep at: ";
    private string END_PAUSE = "end pause - game thread sleep at: ";
    private string PROCESS_LOOP_SLEEP = "processLoopSleep";
    private long pauseWait = 0L;
    private bool notified = false;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_RunnableCanvas()
{
    this.nullUtil = NullUtil.getInstance();
    this.stdUtil = StdUtil.getInstance();
    this.systemWrapper = ABSystemWrapper.getInstance();
    this.tsUtil = TsUtil.getInstance();
    this.thread = NullThread.NULL_THREAD;
    this.currentThread = NullThread.NULL_THREAD;
    this.loopTimeHelper = new TimeDelayHelper(NullWaitGameRunnable.getInstance().WAIT);
    this.runnableCanvasRefreshHelper = Processor.getInstance();
    this.commonLabels = CommonLabels.getInstance();
    this.threadObjectUtil = ThreadObjectUtil.getInstance();
}
    static if (__traits(hasMember, org_allbinary_graphics_displayable_MyCanvas.MyCanvas, "showNotify") && __traits(getOverloads, org_allbinary_graphics_displayable_MyCanvas.MyCanvas, "showNotify").length > 0) alias showNotify = org_allbinary_graphics_displayable_MyCanvas.MyCanvas.showNotify;
    

    this(CommandListener commandListener, BasicArrayList childNameList, bool hasParam)
    {
        super(CommonStrings.getInstance().UNKNOWN, childNameList);
        this.jfields_RunnableCanvas();
        this.logUtil.putF(jstr(new StringMaker().append("RunnableCanvas delay: ").appendint(this.loopTimeHelper.delay)), this, this.commonStrings.CONSTRUCTOR);
        this.runnableCanvasRefreshHelper = new RunnableCanvasRefreshHelper(this);
        if (commandListener !is null) {
            this.initCommands(commandListener);
        } else if (hasParam) {
            this.logUtil.putF("commandListener was null", this, "initCommands");
        }
    }
    

    void initCommands(CommandListener cmdListener)
    {
        this.logUtil.putF(this.commonStrings.NOT_IMPLEMENTED, this, "initCommands");
    }
    

    bool isMainCanvas()
    {
        if (this.getCustomCommandListener() !is null) {
            return true;
        } else {
            return false;
        }
        return false;
    }
    

    void setThread(Thread thread)
    {
        this.thread = thread;
    }
    

    void setRunning(bool running)
    {
        this.running = running;
        if (!this.running) {
            this.thread = NullThread.NULL_THREAD;
            {
                this.threadObjectUtil.notifyObject(this);
            }
        }
        this.logUtil.putF(jstr(new StringMaker().append(this.IS_RUNNING).appendboolean(this.running)), this, this.SET_RUNNING);
    }
    

    bool isRunning()
    {
        if (this.thread is this.currentThread) {
            return this.running;
        } else {
            StringMaker stringBuffer = new StringMaker();
            stringBuffer.append(this.THREAD);
            if (this.thread !is null) {
                stringBuffer.append(jstr(this.thread));
            }
            stringBuffer.append(this.NOT_EQUAL);
            if (this.currentThread !is null) {
                stringBuffer.append(StringUtil.getInstance().toString(this.currentThread));
            }
            this.logUtil.putF(jstr(stringBuffer), this, this.IS_RUNNING);
            return false;
        }
        return false;
    }
    

    TimeDelayHelper getLoopTimeHelperP()
    {
        return this.loopTimeHelper;
    }
    

    void setWait(int wait)
    {
        this.loopTimeHelper.delay = wait;
        this.pauseWait = cast(long) (wait) * 3L;
        this.logUtil.putF(jstr(new StringMaker().append("setWait - delay: ").appendint(this.loopTimeHelper.delay)), this, this.commonStrings.CONSTRUCTOR);
    }
    

    int getWait()
    {
        return this.loopTimeHelper.delay;
    }
    

    void setCurrentThread()
    {
        this.currentThread = Thread.currentThread();
    }
    

    void setCurrentThreadFake()
    {
        this.currentThread = this.thread;
    }
    

    override void showNotify()
    {
        try {
            this.stopWaiting();
        } catch (JException e) {
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "showNotify", e);
        }
    }
    

    private void stopWaiting()
    {
        this.notified = true;
        {
            this.threadObjectUtil.notifyObject(this);
        }
        this.repaint();
    }
    

    void waitOnNotify(long wait)
    {
        if (!this.notified) {
            if (wait > 0L) {
                this.threadObjectUtil.waitObjectFor(this, wait);
            } else {
                this.threadObjectUtil.waitObject(this);
            }
        }
    }
    

    void processSleep()
    {
        Thread.sleep(this.pauseWait);
    }
    

    bool isPausable()
    {
        return false;
    }
    

    void processGameSleep(long sleep)
    {
        Thread.sleep(sleep);
    }
    

    void processLoopSleep()
    {
        this.runnableCanvasRefreshHelper.process();
        if (this.isPaused()) {
            StringMaker stringMaker = new StringMaker();
            if (this.isRunning() && !this.isSingleThread()) {
                stringMaker.delete_(0, stringMaker.length());
                long currentTimeMillis = this.systemWrapper.currentTimeMillis();
                this.logUtil.putF(jstr(stringMaker.append(this.START_PAUSE).appendlong(currentTimeMillis).append(this.PAUSE_SLEEP).appendlong(this.pauseWait)), this, this.PROCESS_LOOP_SLEEP);
                while (this.isPaused() && this.isRunning() && !this.isSingleThread()) {
                    this.processSleep();
                    if (!this.isPausable()) {
                        stringMaker.delete_(0, stringMaker.length());
                        this.logUtil.putF(jstr(stringMaker.append(this.END_PAUSE).appendlong(currentTimeMillis)), this, this.PROCESS_LOOP_SLEEP);
                        return;
                    }
                }
            }
        }
        long elapsedTime = this.loopTimeHelper.getElapsedTNT();
        long wait = cast(long) (this.loopTimeHelper.delay);
        if (elapsedTime > wait) {
            elapsedTime = wait;
        } else {
            this.processGameSleep(wait - elapsedTime);
        }
    }
    

    bool isSingleThread()
    {
        return false;
    }
    

    void run()
    {
        this.setCurrentThread();
    }
    

    void end2()
    {
    }
    

    int getType()
    {
        return -1;
    }
}

