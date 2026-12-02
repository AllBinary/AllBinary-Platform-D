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
module org_allbinary_thread_PathFindingThreadPool;

import jall;
static import org_allbinary_thread_ThreadPool;
static import org_allbinary_thread_PriorityRunnable;

//This is mainly for network communications.
class PathFindingThreadPool : org_allbinary_thread_ThreadPool.ThreadPool
{
    alias ThreadPool = org_allbinary_thread_ThreadPool.ThreadPool;
    alias PriorityRunnable = org_allbinary_thread_PriorityRunnable.PriorityRunnable;
    private static __gshared ThreadPool jcell_instance;
    private static ref ThreadPool instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new PathFindingThreadPool("PathFinding", 1, 1);
}
    static if (__traits(hasMember, org_allbinary_thread_ThreadPool.ThreadPool, "runTaskWithPriority") && __traits(getOverloads, org_allbinary_thread_ThreadPool.ThreadPool, "runTaskWithPriority").length > 0) alias runTaskWithPriority = org_allbinary_thread_ThreadPool.ThreadPool.runTaskWithPriority;
    static if (__traits(hasMember, org_allbinary_thread_ThreadPool.ThreadPool, "runTask") && __traits(getOverloads, org_allbinary_thread_ThreadPool.ThreadPool, "runTask").length > 0) alias runTask = org_allbinary_thread_ThreadPool.ThreadPool.runTask;
    static if (__traits(hasMember, org_allbinary_thread_ThreadPool.ThreadPool, "startTask") && __traits(getOverloads, org_allbinary_thread_ThreadPool.ThreadPool, "startTask").length > 0) alias startTask = org_allbinary_thread_ThreadPool.ThreadPool.startTask;
    static if (__traits(hasMember, org_allbinary_thread_ThreadPool.ThreadPool, "completedTask") && __traits(getOverloads, org_allbinary_thread_ThreadPool.ThreadPool, "completedTask").length > 0) alias completedTask = org_allbinary_thread_ThreadPool.ThreadPool.completedTask;
    

    static ThreadPool getInstance()
    {
        return PathFindingThreadPool.instance;
    }
    

    this(string poolName, int numThreads, int priority)
    {
        super(poolName, numThreads, ThreadPool.NORMAL_PRIORITY);
    }
    

    override void runTaskWithPriority(PriorityRunnable task)
    {
        super.runTaskWithPriority(task);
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

