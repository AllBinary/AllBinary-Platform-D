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
module org_allbinary_input_motion_button_TouchScreenFactory;

import jall;
static import org_allbinary_input_motion_button_TouchScreenTypesFactory;
static import org_allbinary_input_motion_button_TouchScreenType;

class TouchScreenFactory : JObjectBase
{
    alias TouchScreenTypesFactory = org_allbinary_input_motion_button_TouchScreenTypesFactory.TouchScreenTypesFactory;
    alias TouchScreenType = org_allbinary_input_motion_button_TouchScreenType.TouchScreenType;
    private bool multiTouch;
    private bool touch;
    private TouchScreenType touchScreenType;
    private static __gshared TouchScreenFactory jcell_SINGLETON;
    private static ref TouchScreenFactory SINGLETON() { jclinit(); return jcell_SINGLETON; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_SINGLETON = new TouchScreenFactory();
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_TouchScreenFactory()
{
    this.touchScreenType = TouchScreenTypesFactory.getInstance().NOTOUCH;
}
    

    this()
    {
        this.jfields_TouchScreenFactory();
    }
    

    static TouchScreenFactory getInstance()
    {
        return TouchScreenFactory.SINGLETON;
    }
    

    bool isMultiTouch()
    {
        return this.multiTouch;
    }
    

    void setTouch(bool touch)
    {
    }
    

    bool isTouch()
    {
        return this.touch;
    }
    

    TouchScreenType getTouchScreenType()
    {
        return this.touchScreenType;
    }
}

