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
module org_allbinary_game_input_event_GameKeyEventFactory;

import jall;
static import org_allbinary_game_input_GameKeyEventSourceInterface;
static import org_allbinary_game_input_Input;
static import org_allbinary_game_input_InputFactory;
static import org_allbinary_logic_NullUtil;
static import org_allbinary_logic_communication_log_LogUtil;
static import org_allbinary_game_input_event_GameKeyEvent;

class GameKeyEventFactory : JObjectBase
{
    alias GameKeyEventSourceInterface = org_allbinary_game_input_GameKeyEventSourceInterface.GameKeyEventSourceInterface;
    alias Input = org_allbinary_game_input_Input.Input;
    alias InputFactory = org_allbinary_game_input_InputFactory.InputFactory;
    alias NullUtil = org_allbinary_logic_NullUtil.NullUtil;
    alias LogUtil = org_allbinary_logic_communication_log_LogUtil.LogUtil;
    alias GameKeyEvent = org_allbinary_game_input_event_GameKeyEvent.GameKeyEvent;
    LogUtil logUtil;
    int TOUCH_BUTTON_SOURCE_ID = 2;
    int MOTION_GESTURE_SOURCE_ID = 3;
    private int MAX_SOURCES = 4;
    private GameKeyEvent[][] ARRAY;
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
private void jfields_GameKeyEventFactory()
{
    this.logUtil = LogUtil.getInstance();
    this.ARRAY = new GameKeyEvent[][](this.MAX_SOURCES, InputFactory.getInstance().MAX);
}
    

    static GameKeyEventFactory getInstance()
    {
        if (GameKeyEventFactory.instance is NullUtil.getInstance().NULL_OBJECT) {
            GameKeyEventFactory.instance = new GameKeyEventFactory();
        }
        return jcast!(GameKeyEventFactory)(GameKeyEventFactory.instance);
    }
    

    this()
    {
        this.jfields_GameKeyEventFactory();
    }
    

    void init_()
    {
        NullUtil nullUtil = NullUtil.getInstance();
        int size = InputFactory.getInstance().MAX;
        for (int index = this.MAX_SOURCES; --index >= 0; ) {
            for (int index2 = size; --index2 >= 0; ) {
                this.ARRAY[index][index2] = GameKeyEvent.createEvent(nullUtil.NULL_OBJECT, index, index2);
            }
        }
    }
    

    GameKeyEvent getInstanceForKey(GameKeyEventSourceInterface anyType, int key)
    {
        GameKeyEvent gameKeyEvent = this.ARRAY[anyType.getSourceId()][key];
        return gameKeyEvent;
    }
    

    GameKeyEvent getInstanceForInput(GameKeyEventSourceInterface anyType, Input input)
    {
        GameKeyEvent gameKeyEvent = this.ARRAY[anyType.getSourceId()][input.getId()];
        return gameKeyEvent;
    }
}

