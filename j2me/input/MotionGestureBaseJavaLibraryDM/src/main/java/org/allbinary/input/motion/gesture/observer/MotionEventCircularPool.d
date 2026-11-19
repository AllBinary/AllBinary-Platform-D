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
module org_allbinary_input_motion_gesture_observer_MotionEventCircularPool;

import jall;
static import org_allbinary_game_input_InputFactory;
static import org_allbinary_input_motion_gesture_MotionGestureInput;
static import org_allbinary_input_motion_gesture_TouchMotionGestureFactory;
static import org_allbinary_logic_util_event_AllBinaryEventCircularPool;
static import org_allbinary_input_motion_gesture_observer_MotionEventFactory;
static import org_allbinary_input_motion_gesture_observer_MotionGestureEvent;

class MotionEventCircularPool : JObjectBase
{
    alias InputFactory = org_allbinary_game_input_InputFactory.InputFactory;
    alias MotionGestureInput = org_allbinary_input_motion_gesture_MotionGestureInput.MotionGestureInput;
    alias TouchMotionGestureFactory = org_allbinary_input_motion_gesture_TouchMotionGestureFactory.TouchMotionGestureFactory;
    alias AllBinaryEventCircularPool = org_allbinary_logic_util_event_AllBinaryEventCircularPool.AllBinaryEventCircularPool;
    alias MotionEventFactory = org_allbinary_input_motion_gesture_observer_MotionEventFactory.MotionEventFactory;
    alias MotionGestureEvent = org_allbinary_input_motion_gesture_observer_MotionGestureEvent.MotionGestureEvent;
    private int MIN;
    private AllBinaryEventCircularPool eventPool;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_MotionEventCircularPool()
{
    this.MIN = TouchMotionGestureFactory.getInstance().LAST_MOTION.getId();
    this.eventPool = new AllBinaryEventCircularPool((InputFactory.getInstance().MAX - 1) - this.MIN);
}
    

    static MotionEventCircularPool createPool(int id)
    {
        return new MotionEventCircularPool(id);
    }
    

    this(int id)
    {
        this.jfields_MotionEventCircularPool();
        this.eventPool.initAllBinaryEventCircularPool(new MotionEventFactory(this.eventPool, id));
    }
    

    MotionGestureEvent getInstance(MotionGestureInput motionGestureInput)
    {
        return jcast!(MotionGestureEvent)(this.eventPool.getInstance(motionGestureInput.getId() - this.MIN));
    }
}

