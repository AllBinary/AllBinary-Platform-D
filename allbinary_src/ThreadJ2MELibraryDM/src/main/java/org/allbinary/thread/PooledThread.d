/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2025 AllBinary 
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
module org_allbinary_thread_PooledThread;

import jall;
static import org_allbinary_logic_communication_log_LogUtil;
static import org_allbinary_logic_string_StringMaker;
static import org_allbinary_logic_string_StringUtil;
static import org_allbinary_string_CommonStrings;
static import org_allbinary_thread_ThreadObjectUtil;
static import org_allbinary_thread_ThreadPool;

class PooledThread : Thread
{
    alias LogUtil = org_allbinary_logic_communication_log_LogUtil.LogUtil;
    alias StringMaker = org_allbinary_logic_string_StringMaker.StringMaker;
    alias StringUtil = org_allbinary_logic_string_StringUtil.StringUtil;
    alias CommonStrings = org_allbinary_string_CommonStrings.CommonStrings;
    alias ThreadObjectUtil = org_allbinary_thread_ThreadObjectUtil.ThreadObjectUtil;
    alias ThreadPool = org_allbinary_thread_ThreadPool.ThreadPool;
    private LogUtil logUtil;
    private CommonStrings commonStrings;
    private ThreadObjectUtil threadObjectUtil;
    private ThreadPool threadPool;
    private string INTERRUPT_EXCEPTION = "Exit InterruptedException";

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_PooledThread()
{
    this.logUtil = LogUtil.getInstance();
    this.commonStrings = CommonStrings.getInstance();
    this.threadObjectUtil = ThreadObjectUtil.getInstance();
}
    static if (__traits(hasMember, Thread, "run") && __traits(getOverloads, Thread, "run").length > 0) alias run = Thread.run;
    

    this(ThreadPool threadPool)
    {
        super(threadPool.createName());
        this.jfields_PooledThread();
        this.logUtil.putF(this.commonStrings.CONSTRUCTOR, this, this.commonStrings.CONSTRUCTOR);
        this.threadPool = threadPool;
    }
    

    override void run()
    {
        this.threadPool.threadStarted();
        while (true) {
            Runnable task2 = this.threadObjectUtil.NULL_PRIORITY_RUNNABLE;
            try {
                task2 = this.threadPool.getTask();
                this.threadPool.runningTask = true;
                this.threadPool.startTask(task2);
            } catch (JInterruptedException ex) {
                LogUtil logUtil = LogUtil.getInstance();
                logUtil.putF(this.INTERRUPT_EXCEPTION, this, this.commonStrings.RUN);
                break;
            }
            if (task2 is this.threadObjectUtil.NULL_PRIORITY_RUNNABLE) {
                break;
            }
            try {
                task2.run();
                this.threadPool.completedTask(task2);
                this.threadPool.runningTask = false;
            } catch (JException e) {
                LogUtil logUtil = LogUtil.getInstance();
                logUtil.put(jstr(new StringMaker().append(this.commonStrings.EXCEPTION_LABEL).append(StringUtil.getInstance().toString(task2))), this, this.commonStrings.RUN, e);
            }
        }
        this.threadPool.threadStopped();
    }
}

