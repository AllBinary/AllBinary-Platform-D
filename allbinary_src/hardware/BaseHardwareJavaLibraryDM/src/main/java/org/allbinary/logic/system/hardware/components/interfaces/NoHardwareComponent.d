/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2025 AllBinary 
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
module org_allbinary_logic_system_hardware_components_interfaces_NoHardwareComponent;

import jall;
static import org_allbinary_logic_string_StringUtil;
static import org_allbinary_logic_system_hardware_components_interfaces_HardwareComponentInterface;

class NoHardwareComponent : JObjectBase, org_allbinary_logic_system_hardware_components_interfaces_HardwareComponentInterface.HardwareComponentInterface
{
    alias StringUtil = org_allbinary_logic_string_StringUtil.StringUtil;
    alias HardwareComponentInterface = org_allbinary_logic_system_hardware_components_interfaces_HardwareComponentInterface.HardwareComponentInterface;
    private static __gshared NoHardwareComponent jcell_instance;
    private static ref NoHardwareComponent instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new NoHardwareComponent();
}
    

    static NoHardwareComponent getInstance()
    {
        return NoHardwareComponent.instance;
    }
    

    bool compareTo(HardwareComponentInterface componentInterface)
    {
        if (this is componentInterface) {
            return true;
        }
        return false;
    }
    

    override string toString()
    {
        return StringUtil.getInstance().NULL_STRING;
    }
}

