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
module org_allbinary_input_gyro_OrientationMotionGestureFactory;

import jall;
static import org_allbinary_game_input_InputFactory;
static import org_allbinary_input_motion_gesture_MotionGestureInput;
static import org_allbinary_logic_NullUtil;

class OrientationMotionGestureFactory : JObjectBase
{
    alias InputFactory = org_allbinary_game_input_InputFactory.InputFactory;
    alias MotionGestureInput = org_allbinary_input_motion_gesture_MotionGestureInput.MotionGestureInput;
    alias NullUtil = org_allbinary_logic_NullUtil.NullUtil;
    MotionGestureInput LEFT;
    MotionGestureInput RIGHT;
    MotionGestureInput UP;
    MotionGestureInput DOWN;
    MotionGestureInput ROLL_LEFT;
    MotionGestureInput ROLL_RIGHT;
    private static __gshared JObject jcell_instance;
    private static ref JObject instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = NullUtil.getInstance().NULL_OBJECT;
}
    

    static OrientationMotionGestureFactory getInstance()
    {
        if (OrientationMotionGestureFactory.instance is NullUtil.getInstance().NULL_OBJECT) {
            OrientationMotionGestureFactory.instance = new OrientationMotionGestureFactory();
        }
        return jcast!(OrientationMotionGestureFactory)(OrientationMotionGestureFactory.instance);
    }
    

    this()
    {
        int MAX = InputFactory.getInstance().MAX;
        this.LEFT = new MotionGestureInput(MAX - 20, "Left Orient");
        this.RIGHT = new MotionGestureInput(MAX - 21, "Right Orient");
        this.UP = new MotionGestureInput(MAX - 22, "Up Orient");
        this.DOWN = new MotionGestureInput(MAX - 23, "Down Orient");
        this.ROLL_LEFT = new MotionGestureInput(MAX - 24, "Roll Left");
        this.ROLL_RIGHT = new MotionGestureInput(MAX - 25, "Roll Right");
    }
}

