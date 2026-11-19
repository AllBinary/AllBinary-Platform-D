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
module org_allbinary_game_input_motion_action_GameKeyCompleteMotionGestureInputEvent;

import jall;
static import org_allbinary_game_input_CompleteMotionGestureInputEvent;
static import org_allbinary_game_input_GameKey;
static import org_allbinary_game_input_GameKeyEventSourceInterface;
static import org_allbinary_game_input_event_GameKeyEvent;
static import org_allbinary_game_input_event_GameKeyEventFactory;
static import org_allbinary_game_input_mapping_InputToGameKeyMapping;
static import org_allbinary_input_motion_gesture_MotionGestureInput;
static import org_allbinary_string_CommonStrings;
static import org_allbinary_game_input_motion_action_GameKeyCompleteMotionGestureInputEventFactory;

class GameKeyCompleteMotionGestureInputEvent : org_allbinary_game_input_CompleteMotionGestureInputEvent.CompleteMotionGestureInputEvent, org_allbinary_game_input_GameKeyEventSourceInterface.GameKeyEventSourceInterface
{
    alias CompleteMotionGestureInputEvent = org_allbinary_game_input_CompleteMotionGestureInputEvent.CompleteMotionGestureInputEvent;
    alias GameKey = org_allbinary_game_input_GameKey.GameKey;
    alias GameKeyEventSourceInterface = org_allbinary_game_input_GameKeyEventSourceInterface.GameKeyEventSourceInterface;
    alias GameKeyEvent = org_allbinary_game_input_event_GameKeyEvent.GameKeyEvent;
    alias GameKeyEventFactory = org_allbinary_game_input_event_GameKeyEventFactory.GameKeyEventFactory;
    alias InputToGameKeyMapping = org_allbinary_game_input_mapping_InputToGameKeyMapping.InputToGameKeyMapping;
    alias MotionGestureInput = org_allbinary_input_motion_gesture_MotionGestureInput.MotionGestureInput;
    alias CommonStrings = org_allbinary_string_CommonStrings.CommonStrings;
    alias GameKeyCompleteMotionGestureInputEventFactory = org_allbinary_game_input_motion_action_GameKeyCompleteMotionGestureInputEventFactory.GameKeyCompleteMotionGestureInputEventFactory;
    private GameKeyEventFactory gameKeyEventFactory;
    private int SOURCE_ID;
    private GameKey gameKey;
    private GameKeyEvent gameKeyEvent;
    private InputToGameKeyMapping inputToGameKeyMapping;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_GameKeyCompleteMotionGestureInputEvent()
{
    this.gameKeyEventFactory = GameKeyEventFactory.getInstance();
    this.SOURCE_ID = this.gameKeyEventFactory.MOTION_GESTURE_SOURCE_ID;
    this.gameKey = GameKey.NULL_GAME_KEY;
    this.gameKeyEvent = GameKeyEvent.NONE;
}
    

    this(string name, MotionGestureInput motionGestureInput, InputToGameKeyMapping inputToGameKeyMapping)
    {
        super(name, motionGestureInput);
        this.jfields_GameKeyCompleteMotionGestureInputEvent();
        this.inputToGameKeyMapping = inputToGameKeyMapping;
        GameKeyCompleteMotionGestureInputEventFactory.getInstance().add(this);
        this.update();
    }
    

    int getSourceId()
    {
        return this.SOURCE_ID;
    }
    

    void update()
    {
        try {
            this.setGameKey(this.inputToGameKeyMapping.getInstance(this.getMotionGestureInput().getId()));
            this.setGameKeyEvent(this.gameKeyEventFactory.getInstanceForInput(this, this.getGameKey()));
        } catch (JException e) {
            CommonStrings commonStrings = CommonStrings.getInstance();
            this.logUtil.put(commonStrings.EXCEPTION, this, commonStrings.UPDATE, e);
        }
    }
    

    void setGameKeyEvent(GameKeyEvent gameKeyEvent)
    {
        this.gameKeyEvent = gameKeyEvent;
    }
    

    GameKeyEvent getGameKeyEvent()
    {
        return this.gameKeyEvent;
    }
    

    void setGameKey(GameKey gameKey)
    {
        this.gameKey = gameKey;
    }
    

    GameKey getGameKey()
    {
        return this.gameKey;
    }
}

