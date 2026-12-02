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
module org_allbinary_logic_system_os_windows_WindowsOS;

import jall;
static import org_allbinary_logic_system_os_GenericOperatingSystem;

class WindowsOS : org_allbinary_logic_system_os_GenericOperatingSystem.GenericOperatingSystem
{
    alias GenericOperatingSystem = org_allbinary_logic_system_os_GenericOperatingSystem.GenericOperatingSystem;
    static if (__traits(hasMember, org_allbinary_logic_system_os_GenericOperatingSystem.GenericOperatingSystem, "isAutoHide") && __traits(getOverloads, org_allbinary_logic_system_os_GenericOperatingSystem.GenericOperatingSystem, "isAutoHide").length > 0) alias isAutoHide = org_allbinary_logic_system_os_GenericOperatingSystem.GenericOperatingSystem.isAutoHide;
    

    this()
    {
        this.scalable = true;
    }
    

    override bool isAutoHide()
    {
        return true;
    }
}

