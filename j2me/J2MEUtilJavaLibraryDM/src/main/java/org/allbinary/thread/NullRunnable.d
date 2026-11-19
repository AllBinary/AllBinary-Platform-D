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
module org_allbinary_thread_NullRunnable;

import jall;
static import org_allbinary_thread_ARunnable;

class NullRunnable : org_allbinary_thread_ARunnable.ARunnable
{
    alias ARunnable = org_allbinary_thread_ARunnable.ARunnable;
    private static __gshared NullRunnable jcell_instance;
    private static ref NullRunnable instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new NullRunnable();
}
    

    static NullRunnable getInstance()
    {
        return NullRunnable.instance;
    }
    

    this()
    {
    }
}

