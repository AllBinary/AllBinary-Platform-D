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
module org_allbinary_thread_NullABRunnable;

import jall;
static import org_allbinary_thread_ABRunnable;

class NullABRunnable : org_allbinary_thread_ABRunnable.ABRunnable
{
    alias ABRunnable = org_allbinary_thread_ABRunnable.ABRunnable;
    private static __gshared NullABRunnable jcell_instance;
    private static ref NullABRunnable instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new NullABRunnable();
}
    static if (__traits(hasMember, org_allbinary_thread_ABRunnable.ABRunnable, "isRunning") && __traits(getOverloads, org_allbinary_thread_ABRunnable.ABRunnable, "isRunning").length > 0) alias isRunning = org_allbinary_thread_ABRunnable.ABRunnable.isRunning;
    

    static NullABRunnable getInstance()
    {
        return NullABRunnable.instance;
    }
    

    override bool isRunning()
    {
        return false;
    }
}

