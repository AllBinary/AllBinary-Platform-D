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
module org_allbinary_game_input_InputFactory;

import jall;
static import org_allbinary_logic_NullUtil;
static import org_allbinary_logic_communication_log_LogUtil;
static import org_allbinary_logic_math_SmallIntegerSingletonFactory;
static import org_allbinary_logic_string_StringMaker;
static import org_allbinary_string_CommonStrings;
static import org_allbinary_game_input_Input;

class InputFactory : JObjectBase
{
    alias NullUtil = org_allbinary_logic_NullUtil.NullUtil;
    alias LogUtil = org_allbinary_logic_communication_log_LogUtil.LogUtil;
    alias SmallIntegerSingletonFactory = org_allbinary_logic_math_SmallIntegerSingletonFactory.SmallIntegerSingletonFactory;
    alias StringMaker = org_allbinary_logic_string_StringMaker.StringMaker;
    alias CommonStrings = org_allbinary_string_CommonStrings.CommonStrings;
    alias Input = org_allbinary_game_input_Input.Input;
    LogUtil logUtil;
    private CommonStrings commonStrings;
    string KEY_CODE_LABEL = "KeyCode: ";
    string DEVICE_ID_LABEL = "DeviceId: ";
    int MAX;
    Input[] inputIntegerArray;
    Input NO_INPUT;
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
private void jfields_InputFactory()
{
    this.logUtil = LogUtil.getInstance();
    this.commonStrings = CommonStrings.getInstance();
    this.MAX = SmallIntegerSingletonFactory.getInstance().getMin();
    this.inputIntegerArray = new Input[](this.MAX);
    this.NO_INPUT = new Input(0, this.commonStrings.UNKNOWN);
}
    

    static InputFactory getInstance()
    {
        if (InputFactory.instance is NullUtil.getInstance().NULL_OBJECT) {
            InputFactory.instance = new InputFactory();
        }
        return jcast!(InputFactory)(InputFactory.instance);
    }
    

    this()
    {
        this.jfields_InputFactory();
        int size = cast(int) this.inputIntegerArray.length;
        for (int index = 0; index < size; index++) {
            this.inputIntegerArray[index] = this.NO_INPUT;
        }
    }
    

    void add(int id, Input input)
    {
        this.inputIntegerArray[id] = input;
    }
    

    Input getInstanceById(int id)
    {
        if (id < 0) {
            id = -id;
        }
        if (id > cast(int) this.inputIntegerArray.length) {
            this.logUtil.putF(jstr(new StringMaker().append("Warning id: ").appendint(id)), this, this.commonStrings.GET_INSTANCE);
            return this.NO_INPUT;
        }
        return this.inputIntegerArray[id];
    }
}

