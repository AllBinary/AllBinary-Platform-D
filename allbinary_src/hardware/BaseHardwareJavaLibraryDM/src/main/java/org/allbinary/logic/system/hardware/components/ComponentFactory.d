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
module org_allbinary_logic_system_hardware_components_ComponentFactory;

import jall;
static import org_allbinary_string_CommonStrings;
static import org_allbinary_logic_system_hardware_components_Component;

class ComponentFactory : JObjectBase
{
    alias CommonStrings = org_allbinary_string_CommonStrings.CommonStrings;
    alias Component = org_allbinary_logic_system_hardware_components_Component.Component;
    Component VGA;
    Component IDE;
    Component SCSI;
    Component BRIDGE;
    Component ETHERNET;
    Component USB;
    Component MULTIMEDIA;
    Component PCI;
    Component RAID;
    Component SMBUS;
    Component PIC;
    Component Class;
    Component UNKNOWN;
    private static __gshared ComponentFactory jcell_instance;
    private static ref ComponentFactory instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new ComponentFactory();
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_ComponentFactory()
{
    this.VGA = new Component("VGA");
    this.IDE = new Component("IDE");
    this.SCSI = new Component("SCSI");
    this.BRIDGE = new Component("bridge");
    this.ETHERNET = new Component("Ethernet");
    this.USB = new Component("USB");
    this.MULTIMEDIA = new Component("Multimedia");
    this.PCI = new Component("PCI");
    this.RAID = new Component("RAID");
    this.SMBUS = new Component("SMBus");
    this.PIC = new Component("PIC");
    this.Class = new Component("Class");
    this.UNKNOWN = new Component(CommonStrings.getInstance().UNKNOWN);
}

this()
{
    this.jfields_ComponentFactory();
}
    

    static ComponentFactory getInstance()
    {
        return ComponentFactory.instance;
    }
}

