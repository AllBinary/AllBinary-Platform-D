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
module org_allbinary_thread_MusicThreadPool;

import jall;
static import org_allbinary_logic_string_StringMaker;
static import org_allbinary_logic_string_StringUtil;
static import org_allbinary_thread_ThreadPool;

class MusicThreadPool : org_allbinary_thread_ThreadPool.ThreadPool
{
    alias StringMaker = org_allbinary_logic_string_StringMaker.StringMaker;
    alias StringUtil = org_allbinary_logic_string_StringUtil.StringUtil;
    alias ThreadPool = org_allbinary_thread_ThreadPool.ThreadPool;
    private static __gshared ThreadPool jcell_THREAD_POOL;
    private static ref ThreadPool THREAD_POOL() { jclinit(); return jcell_THREAD_POOL; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_THREAD_POOL = new ThreadPool("Music", 2, ThreadPool.NORMAL_PRIORITY);
}
    static if (__traits(hasMember, org_allbinary_thread_ThreadPool.ThreadPool, "runTask") && __traits(getOverloads, org_allbinary_thread_ThreadPool.ThreadPool, "runTask").length > 0) alias runTask = org_allbinary_thread_ThreadPool.ThreadPool.runTask;
    static if (__traits(hasMember, org_allbinary_thread_ThreadPool.ThreadPool, "startTask") && __traits(getOverloads, org_allbinary_thread_ThreadPool.ThreadPool, "startTask").length > 0) alias startTask = org_allbinary_thread_ThreadPool.ThreadPool.startTask;
    static if (__traits(hasMember, org_allbinary_thread_ThreadPool.ThreadPool, "completedTask") && __traits(getOverloads, org_allbinary_thread_ThreadPool.ThreadPool, "completedTask").length > 0) alias completedTask = org_allbinary_thread_ThreadPool.ThreadPool.completedTask;
    

    static ThreadPool getInstance()
    {
        return MusicThreadPool.THREAD_POOL;
    }
    

    this(string poolName, int numThreads, int priority)
    {
        super(poolName, numThreads, priority);
    }
    

    override void runTask(Runnable task)
    {
        this.logUtil.putF(jstr(new StringMaker().append(StringUtil.getInstance().toString(task)).appendlong(System.currentTimeMillis())), this, this.threadPoolStrings.ADD_TASK);
        super.runTask(task);
    }
    

    override void startTask(Runnable task)
    {
        this.logUtil.putF(jstr(new StringMaker().append(this.threadPoolStrings.START_TASK).append(StringUtil.getInstance().toString(task)).appendlong(System.currentTimeMillis())), this, this.commonStrings.RUN);
    }
    

    override void completedTask(Runnable task)
    {
        this.logUtil.putF(jstr(new StringMaker().append(this.threadPoolStrings.COMPLETE_TASK).append(StringUtil.getInstance().toString(task)).appendlong(System.currentTimeMillis())), this, this.commonStrings.RUN);
    }
}

