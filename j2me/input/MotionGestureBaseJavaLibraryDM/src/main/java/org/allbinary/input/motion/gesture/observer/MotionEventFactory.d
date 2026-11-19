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
module org_allbinary_input_motion_gesture_observer_MotionEventFactory;

import jall;
static import org_allbinary_game_input_Input;
static import org_allbinary_game_input_InputFactory;
static import org_allbinary_input_motion_gesture_MotionGestureInput;
static import org_allbinary_input_motion_gesture_TouchMotionGestureFactory;
static import org_allbinary_logic_util_event_AllBinaryEventObject;
static import org_allbinary_logic_util_event_AllBinaryEventObjectFactoryInterface;
static import org_allbinary_input_motion_gesture_observer_MotionGestureEvent;

class MotionEventFactory : JObjectBase, org_allbinary_logic_util_event_AllBinaryEventObjectFactoryInterface.AllBinaryEventObjectFactoryInterface
{
    alias Input = org_allbinary_game_input_Input.Input;
    alias InputFactory = org_allbinary_game_input_InputFactory.InputFactory;
    alias MotionGestureInput = org_allbinary_input_motion_gesture_MotionGestureInput.MotionGestureInput;
    alias TouchMotionGestureFactory = org_allbinary_input_motion_gesture_TouchMotionGestureFactory.TouchMotionGestureFactory;
    alias AllBinaryEventObject = org_allbinary_logic_util_event_AllBinaryEventObject.AllBinaryEventObject;
    alias AllBinaryEventObjectFactoryInterface = org_allbinary_logic_util_event_AllBinaryEventObjectFactoryInterface.AllBinaryEventObjectFactoryInterface;
    alias MotionGestureEvent = org_allbinary_input_motion_gesture_observer_MotionGestureEvent.MotionGestureEvent;
    private JObject source;
    private int id;
    private static __gshared int jcell_index;
    private static ref int index() { jclinit(); return jcell_index; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_index = 0;
}
    

    this(JObject source, int id)
    {
        this.source = source;
        this.id = id;
        MotionEventFactory.index = TouchMotionGestureFactory.getInstance().LAST_MOTION.getId();
    }
    

    AllBinaryEventObject getInstance()
    {
        InputFactory inputFactory = InputFactory.getInstance();
        Input input = inputFactory.getInstanceById(MotionEventFactory.index++);
        if (input is inputFactory.NO_INPUT) {
            return new MotionGestureEvent(this.source, this.id, jcast!(MotionGestureInput)(TouchMotionGestureFactory.getInstance().NO_MOTION));
        } else {
            return new MotionGestureEvent(this.source, this.id, jcast!(MotionGestureInput)(input));
        }
        return null;
    }
}

