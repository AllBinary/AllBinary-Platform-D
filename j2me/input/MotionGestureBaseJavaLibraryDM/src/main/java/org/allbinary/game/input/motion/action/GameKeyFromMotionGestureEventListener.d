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
module org_allbinary_game_input_motion_action_GameKeyFromMotionGestureEventListener;

import jall;
static import org_allbinary_game_input_CompleteMotionGestureInputEvent;
static import org_allbinary_game_input_CompleteMotionGestureInputEventListener;
static import org_allbinary_game_input_event_DownGameKeyEventHandler;
static import org_allbinary_game_input_event_GameKeyEvent;
static import org_allbinary_game_input_event_UpGameKeyEventHandler;
static import org_allbinary_logic_communication_log_ForcedLogUtil;
static import org_allbinary_logic_communication_log_LogUtil;
static import org_allbinary_logic_util_event_AllBinaryEventObject;
static import org_allbinary_logic_util_event_EventStrings;
static import org_allbinary_string_CommonStrings;
static import org_allbinary_game_input_motion_action_GameKeyCompleteMotionGestureInputEvent;

class GameKeyFromMotionGestureEventListener : org_allbinary_game_input_CompleteMotionGestureInputEventListener.CompleteMotionGestureInputEventListener
{
    alias CompleteMotionGestureInputEvent = org_allbinary_game_input_CompleteMotionGestureInputEvent.CompleteMotionGestureInputEvent;
    alias CompleteMotionGestureInputEventListener = org_allbinary_game_input_CompleteMotionGestureInputEventListener.CompleteMotionGestureInputEventListener;
    alias DownGameKeyEventHandler = org_allbinary_game_input_event_DownGameKeyEventHandler.DownGameKeyEventHandler;
    alias GameKeyEvent = org_allbinary_game_input_event_GameKeyEvent.GameKeyEvent;
    alias UpGameKeyEventHandler = org_allbinary_game_input_event_UpGameKeyEventHandler.UpGameKeyEventHandler;
    alias ForcedLogUtil = org_allbinary_logic_communication_log_ForcedLogUtil.ForcedLogUtil;
    alias LogUtil = org_allbinary_logic_communication_log_LogUtil.LogUtil;
    alias AllBinaryEventObject = org_allbinary_logic_util_event_AllBinaryEventObject.AllBinaryEventObject;
    alias EventStrings = org_allbinary_logic_util_event_EventStrings.EventStrings;
    alias CommonStrings = org_allbinary_string_CommonStrings.CommonStrings;
    alias GameKeyCompleteMotionGestureInputEvent = org_allbinary_game_input_motion_action_GameKeyCompleteMotionGestureInputEvent.GameKeyCompleteMotionGestureInputEvent;
    LogUtil logUtil;
    private GameKeyEvent previousGameKeyEvent;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_GameKeyFromMotionGestureEventListener()
{
    this.logUtil = LogUtil.getInstance();
    this.previousGameKeyEvent = GameKeyEvent.NONE;
}

this()
{
    this.jfields_GameKeyFromMotionGestureEventListener();
}
    static if (__traits(hasMember, org_allbinary_game_input_CompleteMotionGestureInputEventListener.CompleteMotionGestureInputEventListener, "onEvent") && __traits(getOverloads, org_allbinary_game_input_CompleteMotionGestureInputEventListener.CompleteMotionGestureInputEventListener, "onEvent").length > 0) alias onEvent = org_allbinary_game_input_CompleteMotionGestureInputEventListener.CompleteMotionGestureInputEventListener.onEvent;
    static if (__traits(hasMember, org_allbinary_game_input_CompleteMotionGestureInputEventListener.CompleteMotionGestureInputEventListener, "onCompleteMotionGestureInputEvent") && __traits(getOverloads, org_allbinary_game_input_CompleteMotionGestureInputEventListener.CompleteMotionGestureInputEventListener, "onCompleteMotionGestureInputEvent").length > 0) alias onCompleteMotionGestureInputEvent = org_allbinary_game_input_CompleteMotionGestureInputEventListener.CompleteMotionGestureInputEventListener.onCompleteMotionGestureInputEvent;
    

    override void onEvent(AllBinaryEventObject eventObject)
    {
        ForcedLogUtil.log(EventStrings.getInstance().PERFORMANCE_MESSAGE, this);
    }
    

    override void onCompleteMotionGestureInputEvent(CompleteMotionGestureInputEvent completeMotionGestureInputEvent)
    {
        try {
            GameKeyCompleteMotionGestureInputEvent gameKeyCompleteMotionGestureInputEvent = jcast!(GameKeyCompleteMotionGestureInputEvent)(completeMotionGestureInputEvent);
            GameKeyEvent gameKeyEvent = gameKeyCompleteMotionGestureInputEvent.getGameKeyEvent();
            if (gameKeyEvent !is this.previousGameKeyEvent) {
                if (this.previousGameKeyEvent !is GameKeyEvent.NONE) {
                    UpGameKeyEventHandler.getInstance().fireEvent(this.previousGameKeyEvent);
                }
                this.previousGameKeyEvent = gameKeyEvent;
                if (gameKeyEvent !is null && gameKeyEvent !is GameKeyEvent.NONE) {
                    DownGameKeyEventHandler.getInstance().fireEvent(gameKeyEvent);
                }
            }
        } catch (JException e) {
            CommonStrings commonStrings = CommonStrings.getInstance();
            this.logUtil.put(commonStrings.EXCEPTION, this, "onCompleteMotionGestureInputEvent", e);
        }
    }
}

