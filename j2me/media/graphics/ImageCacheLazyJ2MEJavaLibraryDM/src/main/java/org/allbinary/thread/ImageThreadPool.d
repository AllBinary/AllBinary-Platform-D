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
module org_allbinary_thread_ImageThreadPool;

import jall;
static import org_allbinary_logic_communication_log_LogUtil;
static import org_allbinary_thread_ThreadPool;

//This is mainly for network communications.
class ImageThreadPool : org_allbinary_thread_ThreadPool.ThreadPool
{
    alias LogUtil = org_allbinary_logic_communication_log_LogUtil.LogUtil;
    alias ThreadPool = org_allbinary_thread_ThreadPool.ThreadPool;
    LogUtil logUtil;
    private static __gshared ThreadPool jcell_instance;
    private static ref ThreadPool instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new ImageThreadPool("ImageLoader", 1, ThreadPool.NORMAL_PRIORITY);
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_ImageThreadPool()
{
    this.logUtil = LogUtil.getInstance();
}
    static if (__traits(hasMember, org_allbinary_thread_ThreadPool.ThreadPool, "runTask") && __traits(getOverloads, org_allbinary_thread_ThreadPool.ThreadPool, "runTask").length > 0) alias runTask = org_allbinary_thread_ThreadPool.ThreadPool.runTask;
    static if (__traits(hasMember, org_allbinary_thread_ThreadPool.ThreadPool, "startTask") && __traits(getOverloads, org_allbinary_thread_ThreadPool.ThreadPool, "startTask").length > 0) alias startTask = org_allbinary_thread_ThreadPool.ThreadPool.startTask;
    static if (__traits(hasMember, org_allbinary_thread_ThreadPool.ThreadPool, "completedTask") && __traits(getOverloads, org_allbinary_thread_ThreadPool.ThreadPool, "completedTask").length > 0) alias completedTask = org_allbinary_thread_ThreadPool.ThreadPool.completedTask;
    

    static ThreadPool getInstance()
    {
        return ImageThreadPool.instance;
    }
    

    this(string poolName, int numThreads, int priority)
    {
        super(poolName, numThreads, priority);
        this.jfields_ImageThreadPool();
    }
    

    override void runTask(Runnable task)
    {
        super.runTask(task);
    }
    

    override void startTask(Runnable task)
    {
    }
    

    override void completedTask(Runnable task)
    {
    }
}

