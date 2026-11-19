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
module org_allbinary_logic_system_security_licensing_LockedUtil;

import jall;
static import org_allbinary_logic_system_security_licensing_LockedUtilInterface;
static import org_allbinary_logic_system_security_licensing_LockableFeature;

class LockedUtil : JObjectBase, org_allbinary_logic_system_security_licensing_LockedUtilInterface.LockedUtilInterface
{
    alias LockedUtilInterface = org_allbinary_logic_system_security_licensing_LockedUtilInterface.LockedUtilInterface;
    alias LockableFeature = org_allbinary_logic_system_security_licensing_LockableFeature.LockableFeature;
    private static __gshared LockedUtil jcell_instance;
    private static ref LockedUtil instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new LockedUtil();
}
    

    static LockedUtil getInstance()
    {
        return LockedUtil.instance;
    }
    

    bool isLocked()
    {
        return true;
    }
    

    bool isLockedFeature(LockableFeature lockableFeatrue)
    {
        return true;
    }
}

