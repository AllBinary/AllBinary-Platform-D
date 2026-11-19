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
module org_allbinary_input_motion_button_TouchScreenTypesFactory;

import jall;
static import org_allbinary_input_motion_button_TouchScreenType;

class TouchScreenTypesFactory : JObjectBase
{
    alias TouchScreenType = org_allbinary_input_motion_button_TouchScreenType.TouchScreenType;
    TouchScreenType FINGER;
    TouchScreenType NOTOUCH;
    TouchScreenType STYLUS;
    TouchScreenType UNDEFINED;
    private static __gshared TouchScreenTypesFactory jcell_instance;
    private static ref TouchScreenTypesFactory instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new TouchScreenTypesFactory();
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_TouchScreenTypesFactory()
{
    this.FINGER = new TouchScreenType("Finger");
    this.NOTOUCH = new TouchScreenType("No Touch");
    this.STYLUS = new TouchScreenType("Stylus");
    this.UNDEFINED = new TouchScreenType("Undefined");
}

this()
{
    this.jfields_TouchScreenTypesFactory();
}
    

    static TouchScreenTypesFactory getInstance()
    {
        return TouchScreenTypesFactory.instance;
    }
}

