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
module org_allbinary_input_motion_gesture_configuration_MotionGestureConfigurationFactory;

import jall;
static import org_allbinary_input_motion_gesture_configuration_MotionGestureConfiguration;

class MotionGestureConfigurationFactory : JObjectBase
{
    alias MotionGestureConfiguration = org_allbinary_input_motion_gesture_configuration_MotionGestureConfiguration.MotionGestureConfiguration;
    private static __gshared MotionGestureConfiguration jcell_config;
    private static ref MotionGestureConfiguration config() { jclinit(); return jcell_config; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_config = new MotionGestureConfiguration();
}
    

    this()
    {
    }
    

    static MotionGestureConfiguration getInstance()
    {
        return MotionGestureConfigurationFactory.config;
    }
}

