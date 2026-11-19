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
static import org_allbinary_game_input_mapping_InputToGameKeyMapping;
static import org_allbinary_input_motion_gesture_MotionGestureInput;

class GameKeyCompleteMotionGestureInputEvent : org_allbinary_game_input_CompleteMotionGestureInputEvent.CompleteMotionGestureInputEvent, org_allbinary_game_input_GameKeyEventSourceInterface.GameKeyEventSourceInterface
{
    alias CompleteMotionGestureInputEvent = org_allbinary_game_input_CompleteMotionGestureInputEvent.CompleteMotionGestureInputEvent;
    alias GameKey = org_allbinary_game_input_GameKey.GameKey;
    alias GameKeyEventSourceInterface = org_allbinary_game_input_GameKeyEventSourceInterface.GameKeyEventSourceInterface;
    alias GameKeyEvent = org_allbinary_game_input_event_GameKeyEvent.GameKeyEvent;
    alias InputToGameKeyMapping = org_allbinary_game_input_mapping_InputToGameKeyMapping.InputToGameKeyMapping;
    alias MotionGestureInput = org_allbinary_input_motion_gesture_MotionGestureInput.MotionGestureInput;
    private GameKey gameKey;
    private GameKeyEvent gameKeyEvent;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_GameKeyCompleteMotionGestureInputEvent()
{
    this.gameKey = GameKey.NULL_GAME_KEY;
    this.gameKeyEvent = GameKeyEvent.NONE;
}
    

    this(string name, MotionGestureInput motionGestureInput, InputToGameKeyMapping inputToGameKeyMapping)
    {
        super(name, motionGestureInput);
        this.jfields_GameKeyCompleteMotionGestureInputEvent();
    }
    

    int getSourceId()
    {
        return 0;
    }
    

    void update()
    {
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

