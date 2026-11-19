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
module org_allbinary_input_motion_gesture_observer_CompleteMotionGestureListenerInterface;

import jall;
static import org_allbinary_util_BasicArrayList;

interface CompleteMotionGestureListenerInterface : JObject
{
    alias BasicArrayList = org_allbinary_util_BasicArrayList.BasicArrayList;
    void onMotionGestureCompleted(BasicArrayList list);
}

