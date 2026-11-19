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
module org_allbinary_input_motion_button_TouchScreenTypeFactory;

import jall;
static import org_allbinary_input_motion_button_TouchScreenFactory;

class TouchScreenTypeFactory : JObjectBase
{
    alias TouchScreenFactory = org_allbinary_input_motion_button_TouchScreenFactory.TouchScreenFactory;
    private static __gshared TouchScreenTypeFactory jcell_instance;
    private static ref TouchScreenTypeFactory instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new TouchScreenTypeFactory();
}
    

    static TouchScreenTypeFactory getInstance()
    {
        return TouchScreenTypeFactory.instance;
    }
    

    this()
    {
        TouchScreenFactory touchScreenFactory = TouchScreenFactory.getInstance();
        touchScreenFactory.setTouch(false);
    }
}

