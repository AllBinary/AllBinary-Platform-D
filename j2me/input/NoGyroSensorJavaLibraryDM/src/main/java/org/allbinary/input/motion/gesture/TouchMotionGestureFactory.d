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
module org_allbinary_input_motion_gesture_TouchMotionGestureFactory;

import jall;
static import org_allbinary_game_input_InputFactory;
static import org_allbinary_logic_NullUtil;
static import org_allbinary_input_motion_gesture_MotionGestureInput;

class TouchMotionGestureFactory : JObjectBase
{
    alias InputFactory = org_allbinary_game_input_InputFactory.InputFactory;
    alias NullUtil = org_allbinary_logic_NullUtil.NullUtil;
    alias MotionGestureInput = org_allbinary_input_motion_gesture_MotionGestureInput.MotionGestureInput;
    MotionGestureInput LEFT;
    MotionGestureInput RIGHT;
    MotionGestureInput UP;
    MotionGestureInput DOWN;
    MotionGestureInput PRESSED;
    MotionGestureInput RELEASED;
    MotionGestureInput DIAGONAL_DOWN_RIGHT;
    MotionGestureInput DIAGONAL_DOWN_LEFT;
    MotionGestureInput DIAGONAL_UP_RIGHT;
    MotionGestureInput DIAGONAL_UP_LEFT;
    MotionGestureInput SCROLL_UP;
    MotionGestureInput SCROLL_DOWN;
    MotionGestureInput NO_MOTION;
    MotionGestureInput LAST_MOTION;
    private static __gshared JObject jcell_instance;
    private static ref JObject instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = NullUtil.getInstance().NULL_OBJECT;
}
    

    static TouchMotionGestureFactory getInstance()
    {
        if (TouchMotionGestureFactory.instance is NullUtil.getInstance().NULL_OBJECT) {
            TouchMotionGestureFactory.instance = new TouchMotionGestureFactory();
        }
        return jcast!(TouchMotionGestureFactory)(TouchMotionGestureFactory.instance);
    }
    

    this()
    {
        int MAX = InputFactory.getInstance().MAX;
        this.LEFT = new MotionGestureInput(MAX - 3, "Left Touch");
        this.RIGHT = new MotionGestureInput(MAX - 4, "Right Touch");
        this.UP = new MotionGestureInput(MAX - 5, "Up Touch");
        this.DOWN = new MotionGestureInput(MAX - 6, "Down Touch");
        this.PRESSED = new MotionGestureInput(MAX - 7, "Screen Press");
        this.RELEASED = new MotionGestureInput(MAX - 8, "Released");
        this.DIAGONAL_DOWN_RIGHT = new MotionGestureInput(MAX - 9, "Diagonal Dn R");
        this.DIAGONAL_DOWN_LEFT = new MotionGestureInput(MAX - 10, "Diagonal Dn L");
        this.DIAGONAL_UP_RIGHT = new MotionGestureInput(MAX - 11, "Diagonal Up R");
        this.DIAGONAL_UP_LEFT = new MotionGestureInput(MAX - 12, "Diagonal Up L");
        this.SCROLL_UP = new MotionGestureInput(MAX - 13, "Scroll Up");
        this.SCROLL_DOWN = new MotionGestureInput(MAX - 14, "Scroll Down");
        this.NO_MOTION = new MotionGestureInput(MAX - 2, "No Motion");
        this.LAST_MOTION = new MotionGestureInput(MAX - 19, "Last Motion");
    }
}

