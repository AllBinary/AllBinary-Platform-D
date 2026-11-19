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
module org_allbinary_input_motion_gesture_TrackballMotionGestureFactory;

import jall;
static import org_allbinary_game_input_InputFactory;
static import org_allbinary_logic_NullUtil;
static import org_allbinary_input_motion_gesture_MotionGestureInput;

class TrackballMotionGestureFactory : JObjectBase
{
    alias InputFactory = org_allbinary_game_input_InputFactory.InputFactory;
    alias NullUtil = org_allbinary_logic_NullUtil.NullUtil;
    alias MotionGestureInput = org_allbinary_input_motion_gesture_MotionGestureInput.MotionGestureInput;
    MotionGestureInput LEFT;
    MotionGestureInput RIGHT;
    MotionGestureInput UP;
    MotionGestureInput DOWN;
    private static __gshared JObject jcell_instance;
    private static ref JObject instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = NullUtil.getInstance().NULL_OBJECT;
}
    

    static TrackballMotionGestureFactory getInstance()
    {
        if (TrackballMotionGestureFactory.instance is NullUtil.getInstance().NULL_OBJECT) {
            TrackballMotionGestureFactory.instance = new TrackballMotionGestureFactory();
        }
        return jcast!(TrackballMotionGestureFactory)(TrackballMotionGestureFactory.instance);
    }
    

    this()
    {
        int MAX = InputFactory.getInstance().MAX;
        this.LEFT = new MotionGestureInput(MAX - 26, "L Trackball");
        this.RIGHT = new MotionGestureInput(MAX - 27, "R Trackball");
        this.UP = new MotionGestureInput(MAX - 28, "Up Trackball");
        this.DOWN = new MotionGestureInput(MAX - 29, "D Trackball");
    }
}

