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
module org_allbinary_input_motion_button_BasicTouchInputFactory;

import jall;
static import org_allbinary_game_input_InputFactory;
static import org_allbinary_game_input_mapping_InputToGameKeyMapping;
static import org_allbinary_logic_NullUtil;
static import org_allbinary_logic_communication_log_LogUtil;
static import org_allbinary_logic_string_StringMaker;
static import org_allbinary_string_CommonLabels;
static import org_allbinary_util_BasicArrayList;
static import org_allbinary_util_BasicArrayListD;
static import org_allbinary_input_motion_button_TouchButtonInput;

class BasicTouchInputFactory : JObjectBase
{
    alias InputFactory = org_allbinary_game_input_InputFactory.InputFactory;
    alias InputToGameKeyMapping = org_allbinary_game_input_mapping_InputToGameKeyMapping.InputToGameKeyMapping;
    alias NullUtil = org_allbinary_logic_NullUtil.NullUtil;
    alias LogUtil = org_allbinary_logic_communication_log_LogUtil.LogUtil;
    alias StringMaker = org_allbinary_logic_string_StringMaker.StringMaker;
    alias CommonLabels = org_allbinary_string_CommonLabels.CommonLabels;
    alias BasicArrayList = org_allbinary_util_BasicArrayList.BasicArrayList;
    alias BasicArrayListD = org_allbinary_util_BasicArrayListD.BasicArrayListD;
    alias TouchButtonInput = org_allbinary_input_motion_button_TouchButtonInput.TouchButtonInput;
    LogUtil logUtil;
    TouchButtonInput SPECIAL_BUTTON_SIX;
    TouchButtonInput SPECIAL_BUTTON_FIVE;
    TouchButtonInput SPECIAL_BUTTON_FOUR;
    TouchButtonInput SPECIAL_BUTTON_THREE;
    TouchButtonInput SPECIAL_BUTTON_TWO;
    TouchButtonInput SPECIAL_BUTTON_ONE;
    TouchButtonInput UP;
    TouchButtonInput LEFT;
    TouchButtonInput RIGHT;
    TouchButtonInput DOWN;
    TouchButtonInput NONE;
    private bool initialized = false;
    private BasicArrayList list;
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
private void jfields_BasicTouchInputFactory()
{
    this.logUtil = LogUtil.getInstance();
    this.SPECIAL_BUTTON_SIX = new TouchButtonInput(InputFactory.getInstance().MAX - 30, "Button 6");
    this.SPECIAL_BUTTON_FIVE = new TouchButtonInput(InputFactory.getInstance().MAX - 31, "Button 5");
    this.SPECIAL_BUTTON_FOUR = new TouchButtonInput(InputFactory.getInstance().MAX - 32, "Button 4");
    this.SPECIAL_BUTTON_THREE = new TouchButtonInput(InputFactory.getInstance().MAX - 33, "Button 3");
    this.SPECIAL_BUTTON_TWO = new TouchButtonInput(InputFactory.getInstance().MAX - 34, "Button 2");
    this.SPECIAL_BUTTON_ONE = new TouchButtonInput(InputFactory.getInstance().MAX - 35, "Button 1");
    this.UP = new TouchButtonInput(InputFactory.getInstance().MAX - 36, "Up Button");
    this.LEFT = new TouchButtonInput(InputFactory.getInstance().MAX - 37, "Left Button");
    this.RIGHT = new TouchButtonInput(InputFactory.getInstance().MAX - 38, "Right Button");
    this.DOWN = new TouchButtonInput(InputFactory.getInstance().MAX - 39, "Down Button");
    this.NONE = new TouchButtonInput(InputFactory.getInstance().MAX - 40, "No Button");
    this.list = new BasicArrayListD();
}

this()
{
    this.jfields_BasicTouchInputFactory();
}
    

    static BasicTouchInputFactory getInstance()
    {
        if (BasicTouchInputFactory.instance is NullUtil.getInstance().NULL_OBJECT) {
            BasicTouchInputFactory.instance = new BasicTouchInputFactory();
        }
        return jcast!(BasicTouchInputFactory)(BasicTouchInputFactory.instance);
    }
    

    void init_(InputToGameKeyMapping inputToGameKeyMapping)
    {
        if (!this.initialized) {
            this.initialized = true;
            this.list.add(this.UP);
            this.list.add(this.LEFT);
            this.list.add(this.RIGHT);
            this.list.add(this.DOWN);
            this.list.add(SPECIAL_BUTTON_TWO);
            this.list.add(SPECIAL_BUTTON_FOUR);
            this.list.add(SPECIAL_BUTTON_THREE);
            this.list.add(SPECIAL_BUTTON_ONE);
            this.list.add(SPECIAL_BUTTON_FIVE);
            this.list.add(SPECIAL_BUTTON_SIX);
            this.updateAllList(this.list, inputToGameKeyMapping);
        }
    }
    

    void updateAll(InputToGameKeyMapping inputToGameKeyMapping)
    {
        this.updateAllList(this.getList(), inputToGameKeyMapping);
    }
    

    void updateAllList(BasicArrayList list, InputToGameKeyMapping inputToGameKeyMapping)
    {
        this.logUtil.putF(jstr(new StringMaker().append(CommonLabels.getInstance().START).appendint(list.size())), this, "updateAll");
        for (int index = list.size() - 1; index >= 0; index--) {
            TouchButtonInput touchButtonInput = jcast!(TouchButtonInput)(list.get(index));
            touchButtonInput.update(inputToGameKeyMapping);
        }
    }
    

    BasicArrayList getList()
    {
        return this.list;
    }
}

