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
module org_allbinary_logic_system_hardware_linux_LinuxHardware;

import jall;
static import org_allbinary_logic_StdUtil;
static import org_allbinary_logic_string_StringUtil;
static import org_allbinary_logic_system_hardware_HardwareInterface;
static import org_allbinary_logic_system_hardware_components_interfaces_BridgeInterface;
static import org_allbinary_logic_system_hardware_components_interfaces_CpuInterface;
static import org_allbinary_logic_system_hardware_components_interfaces_EthernetInterface;
static import org_allbinary_logic_system_hardware_components_interfaces_FireWireInterface;
static import org_allbinary_logic_system_hardware_components_interfaces_HardDriveControllerInterface;
static import org_allbinary_logic_system_hardware_components_interfaces_HardDriveInterface;
static import org_allbinary_logic_system_hardware_components_interfaces_HardwareComponentInterface;
static import org_allbinary_logic_system_hardware_components_interfaces_MachineAccessControlAddressInterface;
static import org_allbinary_logic_system_hardware_components_interfaces_MediaInterface;
static import org_allbinary_logic_system_hardware_components_interfaces_MonitorInterface;
static import org_allbinary_logic_system_hardware_components_interfaces_UsbInterface;
static import org_allbinary_logic_system_hardware_components_interfaces_VideoInterface;
static import org_allbinary_util_ABHashtable;

class LinuxHardware : JObjectBase, org_allbinary_logic_system_hardware_HardwareInterface.HardwareInterface
{
    alias StdUtil = org_allbinary_logic_StdUtil.StdUtil;
    alias StringUtil = org_allbinary_logic_string_StringUtil.StringUtil;
    alias HardwareInterface = org_allbinary_logic_system_hardware_HardwareInterface.HardwareInterface;
    alias BridgeInterface = org_allbinary_logic_system_hardware_components_interfaces_BridgeInterface.BridgeInterface;
    alias CpuInterface = org_allbinary_logic_system_hardware_components_interfaces_CpuInterface.CpuInterface;
    alias EthernetInterface = org_allbinary_logic_system_hardware_components_interfaces_EthernetInterface.EthernetInterface;
    alias FireWireInterface = org_allbinary_logic_system_hardware_components_interfaces_FireWireInterface.FireWireInterface;
    alias HardDriveControllerInterface = org_allbinary_logic_system_hardware_components_interfaces_HardDriveControllerInterface.HardDriveControllerInterface;
    alias HardDriveInterface = org_allbinary_logic_system_hardware_components_interfaces_HardDriveInterface.HardDriveInterface;
    alias HardwareComponentInterface = org_allbinary_logic_system_hardware_components_interfaces_HardwareComponentInterface.HardwareComponentInterface;
    alias MachineAccessControlAddressInterface = org_allbinary_logic_system_hardware_components_interfaces_MachineAccessControlAddressInterface.MachineAccessControlAddressInterface;
    alias MediaInterface = org_allbinary_logic_system_hardware_components_interfaces_MediaInterface.MediaInterface;
    alias MonitorInterface = org_allbinary_logic_system_hardware_components_interfaces_MonitorInterface.MonitorInterface;
    alias UsbInterface = org_allbinary_logic_system_hardware_components_interfaces_UsbInterface.UsbInterface;
    alias VideoInterface = org_allbinary_logic_system_hardware_components_interfaces_VideoInterface.VideoInterface;
    alias ABHashtable = org_allbinary_util_ABHashtable.ABHashtable;
    

    this()
    {
    }
    

    MediaInterface getMultimedia(int index)
    {
        throw jthrowable(new JRuntimeException());
    }
    

    BridgeInterface getBridge(int index)
    {
        throw jthrowable(new JRuntimeException());
    }
    

    CpuInterface getCpu(int index)
    {
        throw jthrowable(new JRuntimeException());
    }
    

    EthernetInterface getEthernet(int index)
    {
        throw jthrowable(new JRuntimeException());
    }
    

    FireWireInterface getFireWire(int index)
    {
        throw jthrowable(new JRuntimeException());
    }
    

    HardDriveControllerInterface getHardDriveController(int index)
    {
        throw jthrowable(new JRuntimeException());
    }
    

    HardDriveInterface getHardDrive(int index)
    {
        throw jthrowable(new JRuntimeException());
    }
    

    MachineAccessControlAddressInterface getMachineAccessControlAddress(int index)
    {
        throw jthrowable(new JRuntimeException());
    }
    

    MonitorInterface getMonitor(int index)
    {
        throw jthrowable(new JRuntimeException());
    }
    

    UsbInterface getUsb(int index)
    {
        throw jthrowable(new JRuntimeException());
    }
    

    VideoInterface getVideo(int index)
    {
        throw jthrowable(new JRuntimeException());
    }
    

    HardwareComponentInterface getComponent(int index)
    {
        throw jthrowable(new JRuntimeException());
    }
    

    override string toString()
    {
        return StringUtil.getInstance().EMPTY_STRING;
    }
    

    bool compareTo(HardwareInterface hardwareInterface)
    {
        return true;
    }
    

    ABHashtable difference(HardwareInterface hardwareInterface)
    {
        return StdUtil.getInstance().NULL_TABLE;
    }
    

    bool isNextHardware(string nextLine)
    {
        return false;
    }
}

