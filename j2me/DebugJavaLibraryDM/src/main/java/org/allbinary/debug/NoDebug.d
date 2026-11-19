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
module org_allbinary_debug_NoDebug;

import jall;
static import org_allbinary_debug_DebugInterface;

class NoDebug : JObjectBase, org_allbinary_debug_DebugInterface.DebugInterface
{
    alias DebugInterface = org_allbinary_debug_DebugInterface.DebugInterface;
    private static __gshared DebugInterface jcell_SINGLETON;
    private static ref DebugInterface SINGLETON() { jclinit(); return jcell_SINGLETON; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_SINGLETON = new NoDebug();
}
    

    static DebugInterface getInstance()
    {
        return NoDebug.SINGLETON;
    }
    

    void start()
    {
    }
    

    void stop()
    {
    }
    

    long getMaxTime()
    {
        return 10000L;
    }
    

    long getStartTime()
    {
        return 0L;
    }
    

    bool isRunning()
    {
        return false;
    }
}

