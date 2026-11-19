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
module org_allbinary_logic_system_hardware_HardwareInterface;

import jall;
static import org_allbinary_logic_system_hardware_components_interfaces_HardwareComponentInterface;
static import org_allbinary_util_ABHashtable;

interface HardwareInterface : JObject
{
    alias HardwareComponentInterface = org_allbinary_logic_system_hardware_components_interfaces_HardwareComponentInterface.HardwareComponentInterface;
    alias ABHashtable = org_allbinary_util_ABHashtable.ABHashtable;
    HardwareComponentInterface getComponent(int index);
    string toString();
    bool compareTo(HardwareInterface hardwareInterface);
    ABHashtable difference(HardwareInterface hardwareInterface);
}

