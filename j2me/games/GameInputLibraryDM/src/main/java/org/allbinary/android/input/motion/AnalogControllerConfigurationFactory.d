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
module org_allbinary_android_input_motion_AnalogControllerConfigurationFactory;

import jall;
static import org_allbinary_android_input_motion_event_AnalogControllerConfigurationEvent;
static import org_allbinary_android_input_motion_event_AnalogControllerConfigurationEventHandler;
static import org_allbinary_logic_math_ScaleFactorFactory;

class AnalogControllerConfigurationFactory : JObjectBase
{
    alias AnalogControllerConfigurationEvent = org_allbinary_android_input_motion_event_AnalogControllerConfigurationEvent.AnalogControllerConfigurationEvent;
    alias AnalogControllerConfigurationEventHandler = org_allbinary_android_input_motion_event_AnalogControllerConfigurationEventHandler.AnalogControllerConfigurationEventHandler;
    alias ScaleFactorFactory = org_allbinary_logic_math_ScaleFactorFactory.ScaleFactorFactory;
    int SCALE_FACTOR;
    int SCALE_VALUE;
    private bool available;
    private AnalogControllerConfigurationEvent analogControllerConfigurationEvent;
    private static __gshared AnalogControllerConfigurationFactory jcell_instance;
    private static ref AnalogControllerConfigurationFactory instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new AnalogControllerConfigurationFactory();
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_AnalogControllerConfigurationFactory()
{
    this.SCALE_FACTOR = ScaleFactorFactory.getInstance().DEFAULT_SCALE_FACTOR;
    this.SCALE_VALUE = ScaleFactorFactory.getInstance().DEFAULT_SCALE_VALUE;
    this.analogControllerConfigurationEvent = new AnalogControllerConfigurationEvent(this);
}
    

    static AnalogControllerConfigurationFactory getInstance()
    {
        return AnalogControllerConfigurationFactory.instance;
    }
    

    this()
    {
        this.jfields_AnalogControllerConfigurationFactory();
    }
    

    bool isAvailable()
    {
        return this.available;
    }
    

    void setAvailable(bool available)
    {
        this.available = available;
        AnalogControllerConfigurationEventHandler.getInstance().fireEvent(this.analogControllerConfigurationEvent);
    }
}

