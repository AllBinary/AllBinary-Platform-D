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
module org_allbinary_input_motion_touch_action_DiagonalUpRightTouchInputToGameKeyEventAction;

import jall;
static import org_allbinary_game_input_PlatformInputMappingFactory;
static import org_allbinary_game_input_motion_action_GameKeyCompleteMotionGestureInputEvent;
static import org_allbinary_input_motion_gesture_TouchMotionGestureFactory;
static import org_allbinary_logic_NullUtil;

class DiagonalUpRightTouchInputToGameKeyEventAction : org_allbinary_game_input_motion_action_GameKeyCompleteMotionGestureInputEvent.GameKeyCompleteMotionGestureInputEvent
{
    alias PlatformInputMappingFactory = org_allbinary_game_input_PlatformInputMappingFactory.PlatformInputMappingFactory;
    alias GameKeyCompleteMotionGestureInputEvent = org_allbinary_game_input_motion_action_GameKeyCompleteMotionGestureInputEvent.GameKeyCompleteMotionGestureInputEvent;
    alias TouchMotionGestureFactory = org_allbinary_input_motion_gesture_TouchMotionGestureFactory.TouchMotionGestureFactory;
    alias NullUtil = org_allbinary_logic_NullUtil.NullUtil;
    private static __gshared JObject jcell_instance;
    private static ref JObject instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = NullUtil.getInstance().NULL_OBJECT;
}
    

    static GameKeyCompleteMotionGestureInputEvent getInstance()
    {
        if (DiagonalUpRightTouchInputToGameKeyEventAction.instance is NullUtil.getInstance().NULL_OBJECT) {
            DiagonalUpRightTouchInputToGameKeyEventAction.instance = new DiagonalUpRightTouchInputToGameKeyEventAction();
        }
        return jcast!(GameKeyCompleteMotionGestureInputEvent)(DiagonalUpRightTouchInputToGameKeyEventAction.instance);
    }
    

    this()
    {
        super("Diagonal Up Right Action", TouchMotionGestureFactory.getInstance().DIAGONAL_UP_RIGHT, PlatformInputMappingFactory.getInstance().getPersistentInputMappingInstance().getInputMapping());
    }
}

