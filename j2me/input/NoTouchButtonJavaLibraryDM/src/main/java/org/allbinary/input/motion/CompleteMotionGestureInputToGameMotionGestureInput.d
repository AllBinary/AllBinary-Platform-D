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
module org_allbinary_input_motion_CompleteMotionGestureInputToGameMotionGestureInput;

import jall;
static import org_allbinary_logic_communication_log_PreLogUtil;
static import org_allbinary_string_CommonStrings;

class CompleteMotionGestureInputToGameMotionGestureInput : JObjectBase
{
    alias PreLogUtil = org_allbinary_logic_communication_log_PreLogUtil.PreLogUtil;
    alias CommonStrings = org_allbinary_string_CommonStrings.CommonStrings;
    CommonStrings commonStrings;
    private static __gshared CompleteMotionGestureInputToGameMotionGestureInput jcell_instance;
    private static ref CompleteMotionGestureInputToGameMotionGestureInput instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new CompleteMotionGestureInputToGameMotionGestureInput();
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_CompleteMotionGestureInputToGameMotionGestureInput()
{
    this.commonStrings = CommonStrings.getInstance();
}

this()
{
    this.jfields_CompleteMotionGestureInputToGameMotionGestureInput();
}
    

    static CompleteMotionGestureInputToGameMotionGestureInput getInstance()
    {
        return CompleteMotionGestureInputToGameMotionGestureInput.instance;
    }
    

    void init_()
    {
        PreLogUtil.put("No Touch Button = No Compound Motion Gestures", this, this.commonStrings.INIT);
    }
}

