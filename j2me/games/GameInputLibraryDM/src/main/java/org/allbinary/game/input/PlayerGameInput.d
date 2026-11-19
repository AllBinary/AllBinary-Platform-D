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
module org_allbinary_game_input_PlayerGameInput;

import jall;
static import org_allbinary_game_input_event_GameKeyEvent;
static import org_allbinary_game_input_event_GameKeyEventListenerInterface;
static import org_allbinary_logic_communication_log_ForcedLogUtil;
static import org_allbinary_logic_communication_log_PreLogUtil;
static import org_allbinary_logic_string_StringMaker;
static import org_allbinary_logic_util_event_AllBinaryEventObject;
static import org_allbinary_logic_util_event_EventStrings;
static import org_allbinary_string_CommonLabels;
static import org_allbinary_util_BasicArrayList;
static import org_allbinary_game_input_GameInput;
static import org_allbinary_game_input_GameInputStrings;

class PlayerGameInput : org_allbinary_game_input_GameInput.GameInput, org_allbinary_game_input_event_GameKeyEventListenerInterface.GameKeyEventListenerInterface
{
    alias GameKeyEvent = org_allbinary_game_input_event_GameKeyEvent.GameKeyEvent;
    alias GameKeyEventListenerInterface = org_allbinary_game_input_event_GameKeyEventListenerInterface.GameKeyEventListenerInterface;
    alias ForcedLogUtil = org_allbinary_logic_communication_log_ForcedLogUtil.ForcedLogUtil;
    alias PreLogUtil = org_allbinary_logic_communication_log_PreLogUtil.PreLogUtil;
    alias StringMaker = org_allbinary_logic_string_StringMaker.StringMaker;
    alias AllBinaryEventObject = org_allbinary_logic_util_event_AllBinaryEventObject.AllBinaryEventObject;
    alias EventStrings = org_allbinary_logic_util_event_EventStrings.EventStrings;
    alias CommonLabels = org_allbinary_string_CommonLabels.CommonLabels;
    alias BasicArrayList = org_allbinary_util_BasicArrayList.BasicArrayList;
    alias GameInput = org_allbinary_game_input_GameInput.GameInput;
    alias GameInputStrings = org_allbinary_game_input_GameInputStrings.GameInputStrings;
    GameInputStrings gameInputStrings;
    private int playerInputId;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_PlayerGameInput()
{
    this.gameInputStrings = GameInputStrings.getInstance();
}
    

    this(BasicArrayList gameKeyEventList, BasicArrayList removalGameKeyEventList, int playerInputId)
    {
        super(gameKeyEventList, removalGameKeyEventList);
        this.jfields_PlayerGameInput();
        this.playerInputId = playerInputId;
    }
    

    void onPressGameKeyEvent(GameKeyEvent gameKeyEvent)
    {
        this.add(gameKeyEvent);
        this.addForRemoval(gameKeyEvent);
    }
    

    void onDownGameKeyEvent(GameKeyEvent gameKeyEvent)
    {
        this.add(gameKeyEvent);
    }
    

    void onDownKeyEvent(GameKeyEvent gameKeyEvent)
    {
        this.add(gameKeyEvent);
        this.addForRemoval(gameKeyEvent);
    }
    

    void onDownKey(Integer gameKeyEvent)
    {
        PreLogUtil.put(jstr(new StringMaker().append(CommonLabels.getInstance().START_LABEL).append(jstr(gameKeyEvent))), this, this.gameInputStrings.ON_DOWN_GAME_KEY);
    }
    

    void onUpGameKeyEvent(GameKeyEvent gameKeyEvent)
    {
        this.addForRemoval(gameKeyEvent);
    }
    

    void onUpKeyEvent(Integer gameKeyEvent)
    {
    }
    

    void onEvent(AllBinaryEventObject eventObject)
    {
        ForcedLogUtil.log(EventStrings.getInstance().PERFORMANCE_MESSAGE, this);
    }
    

    int getPlayerInputId()
    {
        return this.playerInputId;
    }
}

