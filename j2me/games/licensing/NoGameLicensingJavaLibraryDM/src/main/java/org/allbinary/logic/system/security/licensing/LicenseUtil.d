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
module org_allbinary_logic_system_security_licensing_LicenseUtil;

import jall;
static import javax_microedition_lcdui_CommandListener;

class LicenseUtil : JObjectBase
{
    alias CommandListener = javax_microedition_lcdui_CommandListener.CommandListener;
    private static __gshared LicenseUtil jcell_instance;
    private static ref LicenseUtil instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new LicenseUtil();
}
    

    static LicenseUtil getInstance()
    {
        return LicenseUtil.instance;
    }
    

    void init_()
    {
    }
    

    bool isRunning()
    {
        return false;
    }
    

    void setRunning(bool running)
    {
    }
    

    bool shouldWait(CommandListener commandListener)
    {
        return this.isRunning();
    }
}

