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
module org_allbinary_logic_system_hardware_NoHardware;

import jall;
static import org_allbinary_logic_StdUtil;
static import org_allbinary_logic_system_hardware_components_interfaces_HardwareComponentInterface;
static import org_allbinary_logic_system_hardware_components_interfaces_NoHardwareComponent;
static import org_allbinary_util_ABHashtable;
static import org_allbinary_logic_system_hardware_HardwareInterface;

class NoHardware : JObjectBase, org_allbinary_logic_system_hardware_HardwareInterface.HardwareInterface
{
    alias StdUtil = org_allbinary_logic_StdUtil.StdUtil;
    alias HardwareComponentInterface = org_allbinary_logic_system_hardware_components_interfaces_HardwareComponentInterface.HardwareComponentInterface;
    alias NoHardwareComponent = org_allbinary_logic_system_hardware_components_interfaces_NoHardwareComponent.NoHardwareComponent;
    alias ABHashtable = org_allbinary_util_ABHashtable.ABHashtable;
    alias HardwareInterface = org_allbinary_logic_system_hardware_HardwareInterface.HardwareInterface;
    private static __gshared HardwareInterface jcell_instance;
    private static ref HardwareInterface instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new NoHardware();
}
    

    static HardwareInterface getInstance()
    {
        return NoHardware.instance;
    }
    

    HardwareComponentInterface getComponent(int index)
    {
        return NoHardwareComponent.getInstance();
    }
    

    override string toString()
    {
        return "No Hardware";
    }
    

    bool compareTo(HardwareInterface hardwareInterface)
    {
        return true;
    }
    

    ABHashtable difference(HardwareInterface hardwareInterface)
    {
        return StdUtil.getInstance().NULL_TABLE;
    }
}

