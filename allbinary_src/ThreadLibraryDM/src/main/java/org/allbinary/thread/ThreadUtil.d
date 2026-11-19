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
module org_allbinary_thread_ThreadUtil;

import jall;
static import org_allbinary_logic_communication_log_LogUtil;

class ThreadUtil : JObjectBase
{
    alias LogUtil = org_allbinary_logic_communication_log_LogUtil.LogUtil;
    LogUtil logUtil;
    string JOIN = "join";
    private static __gshared ThreadUtil jcell_instance;
    private static ref ThreadUtil instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new ThreadUtil();
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_ThreadUtil()
{
    this.logUtil = LogUtil.getInstance();
}

this()
{
    this.jfields_ThreadUtil();
}
    

    static ThreadUtil getInstance()
    {
        return ThreadUtil.instance;
    }
    

    bool isRunning(Thread thread)
    {
        if (thread !is null && thread.isAlive()) {
            return true;
        } else {
            return false;
        }
        return false;
    }
    

    void join(Thread thread)
    {
        if (ThreadUtil.getInstance().isRunning(thread)) {
            this.logUtil.putF("Waiting for Thread To Join/End", this, this.JOIN);
            thread.join();
        }
    }
}

