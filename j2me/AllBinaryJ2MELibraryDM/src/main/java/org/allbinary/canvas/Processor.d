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
module org_allbinary_canvas_Processor;

import jall;

class Processor : JObjectBase
{
    private static __gshared Processor jcell_SINGLETON;
    private static ref Processor SINGLETON() { jclinit(); return jcell_SINGLETON; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_SINGLETON = new Processor();
}
    

    static Processor getInstance()
    {
        return Processor.SINGLETON;
    }
    

    void process()
    {
    }
    

    void processt(long timeDelta)
    {
    }
}

