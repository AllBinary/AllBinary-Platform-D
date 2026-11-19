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
module org_allbinary_input_motion_gesture_MotionGestureToMotionGestureActionAssociation;

import jall;
static import org_allbinary_game_input_CompleteMotionGestureInputEvent;
static import org_allbinary_util_BasicArrayList;

class MotionGestureToMotionGestureActionAssociation : JObjectBase
{
    alias CompleteMotionGestureInputEvent = org_allbinary_game_input_CompleteMotionGestureInputEvent.CompleteMotionGestureInputEvent;
    alias BasicArrayList = org_allbinary_util_BasicArrayList.BasicArrayList;
    private BasicArrayList list;
    private CompleteMotionGestureInputEvent motionGestureAction;
    

    this(BasicArrayList list, CompleteMotionGestureInputEvent commandAction)
    {
        this.list = list;
        this.motionGestureAction = commandAction;
    }
    

    BasicArrayList getMotionGesture()
    {
        return this.list;
    }
    

    void setMotionGestures(BasicArrayList list)
    {
        this.list = list;
    }
    

    CompleteMotionGestureInputEvent getCommandAction()
    {
        return this.motionGestureAction;
    }
    

    void setMotionGestureAction(CompleteMotionGestureInputEvent commandAction)
    {
        this.motionGestureAction = commandAction;
    }
    

    bool isMotionGestureArrayEquals(BasicArrayList aList)
    {
        int size = aList.size();
        if (this.list.size() != size) {
            return false;
        }
        for (int i = size - 1; i >= 0; i--) {
            if (aList.objectArray[i] != this.list.objectArray[i]) {
                return false;
            }
        }
        return true;
    }
}

