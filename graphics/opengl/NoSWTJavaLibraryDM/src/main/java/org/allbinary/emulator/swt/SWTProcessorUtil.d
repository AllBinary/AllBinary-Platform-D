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
module org_allbinary_emulator_swt_SWTProcessorUtil;

import jall;
static import org_allbinary_emulator_swt_SWTProcessor;

class SWTProcessorUtil : JObjectBase
{
    alias SWTProcessor = org_allbinary_emulator_swt_SWTProcessor.SWTProcessor;
    SWTProcessor swtProcessor;
    private static __gshared SWTProcessorUtil jcell_instance;
    private static ref SWTProcessorUtil instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new SWTProcessorUtil();
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_SWTProcessorUtil()
{
    this.swtProcessor = SWTProcessor.getInstance();
}

this()
{
    this.jfields_SWTProcessorUtil();
}
    

    static SWTProcessorUtil getInstance()
    {
        return SWTProcessorUtil.instance;
    }
}

