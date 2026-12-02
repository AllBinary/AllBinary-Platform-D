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
module org_allbinary_input_motion_touch_action_ReleaseTouchInputToGameKeyEventAction;

import jall;
static import org_allbinary_game_input_GameKey;
static import org_allbinary_game_input_GameKeyFactory;
static import org_allbinary_game_input_PlatformInputMappingFactory;
static import org_allbinary_game_input_event_GameKeyEventFactory;
static import org_allbinary_game_input_motion_action_GameKeyCompleteMotionGestureInputEvent;
static import org_allbinary_input_motion_gesture_TouchMotionGestureFactory;
static import org_allbinary_logic_NullUtil;
static import org_allbinary_string_CommonStrings;

class ReleaseTouchInputToGameKeyEventAction : org_allbinary_game_input_motion_action_GameKeyCompleteMotionGestureInputEvent.GameKeyCompleteMotionGestureInputEvent
{
    alias GameKey = org_allbinary_game_input_GameKey.GameKey;
    alias GameKeyFactory = org_allbinary_game_input_GameKeyFactory.GameKeyFactory;
    alias PlatformInputMappingFactory = org_allbinary_game_input_PlatformInputMappingFactory.PlatformInputMappingFactory;
    alias GameKeyEventFactory = org_allbinary_game_input_event_GameKeyEventFactory.GameKeyEventFactory;
    alias GameKeyCompleteMotionGestureInputEvent = org_allbinary_game_input_motion_action_GameKeyCompleteMotionGestureInputEvent.GameKeyCompleteMotionGestureInputEvent;
    alias TouchMotionGestureFactory = org_allbinary_input_motion_gesture_TouchMotionGestureFactory.TouchMotionGestureFactory;
    alias NullUtil = org_allbinary_logic_NullUtil.NullUtil;
    alias CommonStrings = org_allbinary_string_CommonStrings.CommonStrings;
    private GameKey NONE;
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
private void jfields_ReleaseTouchInputToGameKeyEventAction()
{
    this.NONE = GameKeyFactory.getInstance().NONE;
}
    static if (__traits(hasMember, org_allbinary_game_input_motion_action_GameKeyCompleteMotionGestureInputEvent.GameKeyCompleteMotionGestureInputEvent, "update") && __traits(getOverloads, org_allbinary_game_input_motion_action_GameKeyCompleteMotionGestureInputEvent.GameKeyCompleteMotionGestureInputEvent, "update").length > 0) alias update = org_allbinary_game_input_motion_action_GameKeyCompleteMotionGestureInputEvent.GameKeyCompleteMotionGestureInputEvent.update;
    

    static GameKeyCompleteMotionGestureInputEvent getInstance()
    {
        if (ReleaseTouchInputToGameKeyEventAction.instance is NullUtil.getInstance().NULL_OBJECT) {
            ReleaseTouchInputToGameKeyEventAction.instance = new ReleaseTouchInputToGameKeyEventAction();
        }
        return jcast!(GameKeyCompleteMotionGestureInputEvent)(ReleaseTouchInputToGameKeyEventAction.instance);
    }
    

    this()
    {
        super("Release Action", TouchMotionGestureFactory.getInstance().RELEASED, PlatformInputMappingFactory.getInstance().getPersistentInputMappingInstance().getInputMapping());
        this.jfields_ReleaseTouchInputToGameKeyEventAction();
        try {
            this.setGameKey(this.NONE);
            this.setGameKeyEvent(GameKeyEventFactory.getInstance().getInstanceForInput(this, this.NONE));
        } catch (JException e) {
            CommonStrings commonStrings = CommonStrings.getInstance();
            this.logUtil.put(commonStrings.EXCEPTION, this, commonStrings.CONSTRUCTOR, e);
        }
    }
    

    override void update()
    {
    }
}

