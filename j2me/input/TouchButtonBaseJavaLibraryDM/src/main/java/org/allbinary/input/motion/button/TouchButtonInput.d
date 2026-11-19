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
module org_allbinary_input_motion_button_TouchButtonInput;

import jall;
static import org_allbinary_game_input_GameKey;
static import org_allbinary_game_input_GameKeyEventSourceInterface;
static import org_allbinary_game_input_Input;
static import org_allbinary_game_input_InputFactory;
static import org_allbinary_game_input_event_GameKeyEvent;
static import org_allbinary_game_input_event_GameKeyEventFactory;
static import org_allbinary_game_input_mapping_InputToGameKeyMapping;
static import org_allbinary_logic_communication_log_LogUtil;
static import org_allbinary_string_CommonStrings;

final class TouchButtonInput : org_allbinary_game_input_Input.Input, org_allbinary_game_input_GameKeyEventSourceInterface.GameKeyEventSourceInterface
{
    alias GameKey = org_allbinary_game_input_GameKey.GameKey;
    alias GameKeyEventSourceInterface = org_allbinary_game_input_GameKeyEventSourceInterface.GameKeyEventSourceInterface;
    alias Input = org_allbinary_game_input_Input.Input;
    alias InputFactory = org_allbinary_game_input_InputFactory.InputFactory;
    alias GameKeyEvent = org_allbinary_game_input_event_GameKeyEvent.GameKeyEvent;
    alias GameKeyEventFactory = org_allbinary_game_input_event_GameKeyEventFactory.GameKeyEventFactory;
    alias InputToGameKeyMapping = org_allbinary_game_input_mapping_InputToGameKeyMapping.InputToGameKeyMapping;
    alias LogUtil = org_allbinary_logic_communication_log_LogUtil.LogUtil;
    alias CommonStrings = org_allbinary_string_CommonStrings.CommonStrings;
    LogUtil logUtil;
    private GameKeyEventFactory gameKeyEventFactory;
    private int TOUCH_BUTTON_SOURCE_ID;
    private GameKeyEvent gameKeyEvent;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_TouchButtonInput()
{
    this.logUtil = LogUtil.getInstance();
    this.gameKeyEventFactory = GameKeyEventFactory.getInstance();
    this.TOUCH_BUTTON_SOURCE_ID = this.gameKeyEventFactory.TOUCH_BUTTON_SOURCE_ID;
    this.gameKeyEvent = GameKeyEvent.NONE;
}
    

    this(int id, string name)
    {
        super(id, name);
        this.jfields_TouchButtonInput();
        InputFactory inputFactory = InputFactory.getInstance();
        inputFactory.add(this.getId(), this);
    }
    

    void update(InputToGameKeyMapping inputToGameKeyMapping)
    {
        try {
            GameKey gameKey = inputToGameKeyMapping.getInstance(this.getId());
            this.gameKeyEvent = this.gameKeyEventFactory.getInstanceForInput(this, gameKey);
        } catch (JException e) {
            CommonStrings commonStrings = CommonStrings.getInstance();
            this.logUtil.put(commonStrings.EXCEPTION, this, commonStrings.UPDATE, e);
        }
    }
    

    int getSourceId()
    {
        return this.TOUCH_BUTTON_SOURCE_ID;
    }
    

    GameKeyEvent getGameKeyEvent()
    {
        return this.gameKeyEvent;
    }
}

