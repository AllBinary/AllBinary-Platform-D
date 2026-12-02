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
module org_allbinary_thread_ThreadPool;

import jall;
static import org_allbinary_logic_communication_log_LogUtil;
static import org_allbinary_logic_string_StringMaker;
static import org_allbinary_string_CommonStrings;
static import org_allbinary_util_BasicArrayList;
static import org_allbinary_util_BasicArrayListD;
static import org_allbinary_util_BasicArrayListUtil;
static import org_allbinary_thread_NullRunnable;
static import org_allbinary_thread_ThreadPoolStrings;
static import org_allbinary_thread_ThreadObjectUtil;
static import org_allbinary_thread_PooledThread;
static import org_allbinary_thread_PriorityRunnable;

class ThreadPool : JObjectBase
{
    alias LogUtil = org_allbinary_logic_communication_log_LogUtil.LogUtil;
    alias StringMaker = org_allbinary_logic_string_StringMaker.StringMaker;
    alias CommonStrings = org_allbinary_string_CommonStrings.CommonStrings;
    alias BasicArrayList = org_allbinary_util_BasicArrayList.BasicArrayList;
    alias BasicArrayListD = org_allbinary_util_BasicArrayListD.BasicArrayListD;
    alias BasicArrayListUtil = org_allbinary_util_BasicArrayListUtil.BasicArrayListUtil;
    alias NullRunnable = org_allbinary_thread_NullRunnable.NullRunnable;
    alias ThreadPoolStrings = org_allbinary_thread_ThreadPoolStrings.ThreadPoolStrings;
    alias ThreadObjectUtil = org_allbinary_thread_ThreadObjectUtil.ThreadObjectUtil;
    alias PooledThread = org_allbinary_thread_PooledThread.PooledThread;
    alias PriorityRunnable = org_allbinary_thread_PriorityRunnable.PriorityRunnable;
    LogUtil logUtil;
    CommonStrings commonStrings;
    NullRunnable NULL_RUNNABLE;
    ThreadPoolStrings threadPoolStrings;
    ThreadObjectUtil threadObjectUtil;
    private string poolName;
    private int priority;
    private bool isAlive = false;
    private BasicArrayList taskQueue;
    private int threadID;
    private int numThreads;
    bool runningTask;
    enum string ROOT_NAME = "-PooledThread-";
    static if (__traits(compiles, { enum int jconst_ = Thread.NORM_PRIORITY; })) enum int NORMAL_PRIORITY = Thread.NORM_PRIORITY; else {private static __gshared int jcell_NORMAL_PRIORITY;
    static ref int NORMAL_PRIORITY() { jclinit(); return jcell_NORMAL_PRIORITY; } }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    static if (is(typeof(jcell_NORMAL_PRIORITY))) jcell_NORMAL_PRIORITY = Thread.NORM_PRIORITY;
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_ThreadPool()
{
    this.logUtil = LogUtil.getInstance();
    this.commonStrings = CommonStrings.getInstance();
    this.NULL_RUNNABLE = NullRunnable.getInstance();
    this.threadPoolStrings = ThreadPoolStrings.getInstance();
    this.threadObjectUtil = ThreadObjectUtil.getInstance();
    this.taskQueue = BasicArrayListUtil.getInstance().getImmutableInstance();
}
    

    this(string poolName, int numThreads, int priority)
    {
        this.jfields_ThreadPool();
        this.poolName = poolName;
        this.priority = priority;
        this.numThreads = numThreads;
    }
    

    void init_()
    {
        if (!this.isAlive) {
            this.isAlive = true;
            this.taskQueue = new BasicArrayListD();
            PooledThread pooledThread;
            for (int i = 0; i < this.numThreads; i++) {
                pooledThread = new PooledThread(this);
                pooledThread.setPriority(this.priority);
                pooledThread.start();
            }
        }
    }
    

    void runAPriorityTask()
    {
        throw jthrowable(new JRuntimeException());
    }
    

    void runTaskWithPriority(PriorityRunnable task)
    {
        {
            if (!this.isAlive) {
                this.init_();
            }
            if (task !is null) {
                int size = this.taskQueue.size();
                PriorityRunnable runnable;
                PriorityRunnable lowerPriorityRunnable = this.threadObjectUtil.NULL_PRIORITY_RUNNABLE;
                for (int index = 0; index < size; index++) {
                    runnable = jcast!(PriorityRunnable)(this.taskQueue.get(index));
                    if (runnable.getPriority() > task.getPriority()) {
                        lowerPriorityRunnable = runnable;
                        break;
                    }
                }
                if (lowerPriorityRunnable is this.threadObjectUtil.NULL_PRIORITY_RUNNABLE) {
                    this.taskQueue.add(task);
                } else {
                    int index = this.taskQueue.indexOf(lowerPriorityRunnable);
                    this.taskQueue.addAt(index, task);
                }
                this.notify();
            }
        }
    }
    

    void runTask(Runnable task)
    {
        {
            if (!this.isAlive) {
                this.init_();
            }
            if (task !is null) {
                this.taskQueue.add(task);
                this.notify();
            }
        }
    }
    

    Runnable getTask()
    {
        {
            while (this.taskQueue.size() == 0) {
                if (!this.isAlive) {
                    return this.NULL_RUNNABLE;
                }
                this.wait();
            }
            Runnable runnable = jcast!(Runnable)(this.taskQueue.removeAt(0));
            return runnable;
        }
        return null;
    }
    

    void clear()
    {
        {
            if (this.isAlive) {
                this.taskQueue.clear();
            }
        }
    }
    

    void close()
    {
        {
            if (this.isAlive) {
                this.isAlive = false;
                this.taskQueue.clear();
            }
        }
    }
    

    void join()
    {
        {
            this.isAlive = false;
            this.taskQueue.clear();
            this.notifyAll();
        }
    }
    

    bool isBusy()
    {
        if (!this.isAlive) {
            return false;
        }
        if (this.taskQueue.size() > 0) {
            return true;
        }
        if (this.runningTask) {
            return true;
        }
        return false;
    }
    

    void threadStarted()
    {
    }
    

    void threadStopped()
    {
        if (this.numThreads == 1) {
            this.isAlive = false;
            this.taskQueue.clear();
        }
    }
    

    void startTask(Runnable task)
    {
    }
    

    void completedTask(Runnable task)
    {
    }
    

    string createName()
    {
        return jstr(new StringMaker().append(this.poolName).append(ThreadPool.ROOT_NAME).appendint(this.threadID++));
    }
}

