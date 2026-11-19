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
module org_allbinary_input_motion_gyro_action_RollRightOrientationInputToGameKeyEventAction;

import jall;
static import org_allbinary_game_input_PlatformInputMappingFactory;
static import org_allbinary_game_input_motion_action_GameKeyCompleteMotionGestureInputEvent;
static import org_allbinary_input_gyro_OrientationMotionGestureFactory;
static import org_allbinary_logic_NullUtil;

class RollRightOrientationInputToGameKeyEventAction : org_allbinary_game_input_motion_action_GameKeyCompleteMotionGestureInputEvent.GameKeyCompleteMotionGestureInputEvent
{
    alias PlatformInputMappingFactory = org_allbinary_game_input_PlatformInputMappingFactory.PlatformInputMappingFactory;
    alias GameKeyCompleteMotionGestureInputEvent = org_allbinary_game_input_motion_action_GameKeyCompleteMotionGestureInputEvent.GameKeyCompleteMotionGestureInputEvent;
    alias OrientationMotionGestureFactory = org_allbinary_input_gyro_OrientationMotionGestureFactory.OrientationMotionGestureFactory;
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
        if (RollRightOrientationInputToGameKeyEventAction.instance is NullUtil.getInstance().NULL_OBJECT) {
            RollRightOrientationInputToGameKeyEventAction.instance = new RollRightOrientationInputToGameKeyEventAction();
        }
        return jcast!(GameKeyCompleteMotionGestureInputEvent)(RollRightOrientationInputToGameKeyEventAction.instance);
    }
    

    this()
    {
        super("Roll Right Action", OrientationMotionGestureFactory.getInstance().ROLL_RIGHT, PlatformInputMappingFactory.getInstance().getPersistentInputMappingInstance().getInputMapping());
    }
}

