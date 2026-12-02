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
module org_allbinary_emulator_swt_SWTRunnableProcessor;

import jall;
static import org_eclipse_swt_widgets_Display;
static import org_allbinary_emulator_swt_SWTProcessor;

class SWTRunnableProcessor : org_allbinary_emulator_swt_SWTProcessor.SWTProcessor
{
    alias Display = org_eclipse_swt_widgets_Display.Display;
    alias SWTProcessor = org_allbinary_emulator_swt_SWTProcessor.SWTProcessor;
    private static __gshared SWTRunnableProcessor jcell_instanceR;
    private static ref SWTRunnableProcessor instanceR() { jclinit(); return jcell_instanceR; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instanceR = new SWTRunnableProcessor();
}
    static if (__traits(hasMember, org_allbinary_emulator_swt_SWTProcessor.SWTProcessor, "getInstance") && __traits(getOverloads, org_allbinary_emulator_swt_SWTProcessor.SWTProcessor, "getInstance").length > 0) alias getInstance = org_allbinary_emulator_swt_SWTProcessor.SWTProcessor.getInstance;
    static if (__traits(hasMember, org_allbinary_emulator_swt_SWTProcessor.SWTProcessor, "process") && __traits(getOverloads, org_allbinary_emulator_swt_SWTProcessor.SWTProcessor, "process").length > 0) alias process = org_allbinary_emulator_swt_SWTProcessor.SWTProcessor.process;
    

    static SWTRunnableProcessor getInstance()
    {
        return SWTRunnableProcessor.instanceR;
    }
    

    this()
    {
    }
    

    override void process(Display display)
    {
        this.runnable.run();
    }
}

