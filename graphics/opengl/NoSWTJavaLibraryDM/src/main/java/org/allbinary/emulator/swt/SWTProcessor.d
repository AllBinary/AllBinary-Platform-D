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
module org_allbinary_emulator_swt_SWTProcessor;

import jall;
static import org_eclipse_swt_widgets_Display;
static import org_allbinary_thread_NullRunnable;

class SWTProcessor : JObjectBase
{
    alias Display = org_eclipse_swt_widgets_Display.Display;
    alias NullRunnable = org_allbinary_thread_NullRunnable.NullRunnable;
    Runnable runnable;
    private static __gshared SWTProcessor jcell_instance;
    private static ref SWTProcessor instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new SWTProcessor();
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_SWTProcessor()
{
    this.runnable = NullRunnable.getInstance();
}

this()
{
    this.jfields_SWTProcessor();
}
    

    static SWTProcessor getInstance()
    {
        return SWTProcessor.instance;
    }
    

    void process(Display display)
    {
        display.sleep();
    }
}

