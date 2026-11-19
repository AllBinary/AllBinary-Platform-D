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
module org_allbinary_input_motion_button_TouchButtonStrafeRightResource;

import jall;
static import org_allbinary_input_motion_button_TouchButtonResource;

class TouchButtonStrafeRightResource : org_allbinary_input_motion_button_TouchButtonResource.TouchButtonResource
{
    alias TouchButtonResource = org_allbinary_input_motion_button_TouchButtonResource.TouchButtonResource;
    private static __gshared TouchButtonResource jcell_instance;
    private static ref TouchButtonResource instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new TouchButtonStrafeRightResource();
}
    

    static TouchButtonResource getInstance()
    {
        return TouchButtonStrafeRightResource.instance;
    }
    

    this()
    {
        super("/touch_button_strafe_right_arrow_64_by_64.png", "/touch_button_strafe_right_arrow_hint_64_by_64.png");
    }
}

