// Generated Code Do Not Modify
module org_allbinary_thread_ThreadObjectUtil;

import jall;
static import org_allbinary_TsUtil;
static import org_allbinary_thread_NullPriorityRunnable;
static import org_allbinary_thread_PriorityRunnable;

class ThreadObjectUtil : JObjectBase
{
    alias TsUtil = org_allbinary_TsUtil.TsUtil;
    alias NullPriorityRunnable = org_allbinary_thread_NullPriorityRunnable.NullPriorityRunnable;
    alias PriorityRunnable = org_allbinary_thread_PriorityRunnable.PriorityRunnable;
    PriorityRunnable NULL_PRIORITY_RUNNABLE;
    private static __gshared ThreadObjectUtil jcell_instance;
    private static ref ThreadObjectUtil instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new ThreadObjectUtil();
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_ThreadObjectUtil()
{
    this.NULL_PRIORITY_RUNNABLE = new NullPriorityRunnable();
}

this()
{
    this.jfields_ThreadObjectUtil();
}
    

    static ThreadObjectUtil getInstance()
    {
        return ThreadObjectUtil.instance;
    }
    

    void notifyObject(JObject anyType)
    {
        anyType.notify();
    }
    

    void waitObject(JObject anyType)
    {
        anyType.wait();
    }
    

    void waitObjectFor(JObject anyType, long delay)
    {
        TsUtil.getInstance().waitFor(anyType, delay);
    }
    

    void processThread(Runnable runnable)
    {
        Thread thread = new Thread(runnable);
        thread.start();
    }
}

