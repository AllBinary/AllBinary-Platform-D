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
module org_allbinary_input_motion_button_TouchButtonsBuilderFactory;

import jall;
static import org_allbinary_input_motion_button_NoButtonsTouchInputFactory;
static import org_allbinary_input_motion_button_BaseTouchInput;

class TouchButtonsBuilderFactory : JObjectBase
{
    alias NoButtonsTouchInputFactory = org_allbinary_input_motion_button_NoButtonsTouchInputFactory.NoButtonsTouchInputFactory;
    alias BaseTouchInput = org_allbinary_input_motion_button_BaseTouchInput.BaseTouchInput;
    private static __gshared TouchButtonsBuilderFactory jcell_NO_TOUCH_BUTTON_BUILDER_FACTORY;
    static ref TouchButtonsBuilderFactory NO_TOUCH_BUTTON_BUILDER_FACTORY() { jclinit(); return jcell_NO_TOUCH_BUTTON_BUILDER_FACTORY; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_NO_TOUCH_BUTTON_BUILDER_FACTORY = new TouchButtonsBuilderFactory();
}
    

    BaseTouchInput getInstance()
    {
        return NoButtonsTouchInputFactory.getInstance();
    }
}

