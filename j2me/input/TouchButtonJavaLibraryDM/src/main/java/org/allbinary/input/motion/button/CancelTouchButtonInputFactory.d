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
module org_allbinary_input_motion_button_CancelTouchButtonInputFactory;

import jall;
static import org_allbinary_game_input_InputFactory;
static import org_allbinary_logic_NullUtil;
static import org_allbinary_input_motion_button_TouchButtonInput;
static import org_allbinary_input_motion_button_BasicTouchInputFactory;

class CancelTouchButtonInputFactory : JObjectBase
{
    alias InputFactory = org_allbinary_game_input_InputFactory.InputFactory;
    alias NullUtil = org_allbinary_logic_NullUtil.NullUtil;
    alias TouchButtonInput = org_allbinary_input_motion_button_TouchButtonInput.TouchButtonInput;
    alias BasicTouchInputFactory = org_allbinary_input_motion_button_BasicTouchInputFactory.BasicTouchInputFactory;
    private TouchButtonInput[] cancelInputArray;
    private static __gshared JObject jcell_instance;
    private static ref JObject instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = NullUtil.getInstance().NULL_OBJECT;
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_CancelTouchButtonInputFactory()
{
    this.cancelInputArray = new TouchButtonInput[](InputFactory.getInstance().MAX);
}
    

    static CancelTouchButtonInputFactory getInstance()
    {
        if (CancelTouchButtonInputFactory.instance is NullUtil.getInstance().NULL_OBJECT) {
            CancelTouchButtonInputFactory.instance = new CancelTouchButtonInputFactory();
        }
        return jcast!(CancelTouchButtonInputFactory)(CancelTouchButtonInputFactory.instance);
    }
    

    this()
    {
        this.jfields_CancelTouchButtonInputFactory();
        BasicTouchInputFactory basicTouchInputFactory = BasicTouchInputFactory.getInstance();
        for (int index = cast(int) this.cancelInputArray.length - 1; index >= 0; index--) {
            this.cancelInputArray[index] = basicTouchInputFactory.NONE;
        }
        this.cancelInputArray[basicTouchInputFactory.UP.getSourceId()] = basicTouchInputFactory.DOWN;
        this.cancelInputArray[basicTouchInputFactory.DOWN.getSourceId()] = basicTouchInputFactory.UP;
        this.cancelInputArray[basicTouchInputFactory.LEFT.getSourceId()] = basicTouchInputFactory.RIGHT;
        this.cancelInputArray[basicTouchInputFactory.RIGHT.getSourceId()] = basicTouchInputFactory.LEFT;
    }
    

    TouchButtonInput getCancel(TouchButtonInput touchButtonInput)
    {
        return this.cancelInputArray[touchButtonInput.getSourceId()];
    }
}

