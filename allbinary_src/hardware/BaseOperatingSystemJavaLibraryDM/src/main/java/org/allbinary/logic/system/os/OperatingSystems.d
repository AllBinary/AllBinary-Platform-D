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
module org_allbinary_logic_system_os_OperatingSystems;

import jall;

class OperatingSystems : JObjectBase
{
    string LINUX = "Linux";
    string WINDOWS = "Windows";
    string SOLARIS = "Solaris";
    string WINDOWS2000 = "Windows 2000";
    string WINDOWS_NT = "Windows NT";
    string WINDOWS_10 = "Windows 10";
    string WINDOWS_11 = "Windows 11";
    string WINDOWS_VISTA = "Windows Vista";
    string WINDOWS_XP = "Windows XP";
    string ANDROID;
    string HARMONY = "HarmonyOS";
    private bool unknownSpecificOSAllowed = true;
    private static __gshared OperatingSystems jcell_instance;
    private static ref OperatingSystems instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new OperatingSystems();
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_OperatingSystems()
{
    this.ANDROID = this.LINUX;
}
    

    this()
    {
        this.jfields_OperatingSystems();
    }
    

    bool isUnknownSpecificOSAllowed()
    {
        return this.unknownSpecificOSAllowed;
    }
    

    void setUnknownSpecificOSAllowed(bool aUnknownSpecificOSAllowed)
    {
        this.unknownSpecificOSAllowed = aUnknownSpecificOSAllowed;
    }
    

    static OperatingSystems getInstance()
    {
        return OperatingSystems.instance;
    }
}

