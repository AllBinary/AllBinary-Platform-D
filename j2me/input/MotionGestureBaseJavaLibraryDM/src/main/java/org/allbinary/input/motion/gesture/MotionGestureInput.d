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
module org_allbinary_input_motion_gesture_MotionGestureInput;

import jall;
static import org_allbinary_game_input_Input;
static import org_allbinary_game_input_InputFactory;

final class MotionGestureInput : org_allbinary_game_input_Input.Input
{
    alias Input = org_allbinary_game_input_Input.Input;
    alias InputFactory = org_allbinary_game_input_InputFactory.InputFactory;
    

    this(int id, string name)
    {
        super(id, name);
        InputFactory inputFactory = InputFactory.getInstance();
        inputFactory.add(this.getId(), this);
    }
}

