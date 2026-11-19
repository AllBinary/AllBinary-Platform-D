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
module org_allbinary_emulator_InitEmulatorFactory;

import jall;

class InitEmulatorFactory : JObjectBase
{
    private bool initEmulator = false;
    private static __gshared InitEmulatorFactory jcell_instance;
    private static ref InitEmulatorFactory instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new InitEmulatorFactory();
}
    

    static InitEmulatorFactory getInstance()
    {
        return InitEmulatorFactory.instance;
    }
    

    void setInitEmulator(bool initEmulator)
    {
        this.initEmulator = initEmulator;
    }
    

    bool isInitEmulator()
    {
        return this.initEmulator;
    }
}

