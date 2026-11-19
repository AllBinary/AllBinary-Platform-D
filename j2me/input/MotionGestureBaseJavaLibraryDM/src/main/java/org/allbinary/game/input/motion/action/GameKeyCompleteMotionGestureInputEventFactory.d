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
module org_allbinary_game_input_motion_action_GameKeyCompleteMotionGestureInputEventFactory;

import jall;
static import org_allbinary_logic_communication_log_LogUtil;
static import org_allbinary_logic_string_StringMaker;
static import org_allbinary_string_CommonLabels;
static import org_allbinary_util_BasicArrayList;
static import org_allbinary_util_BasicArrayListD;
static import org_allbinary_game_input_motion_action_GameKeyCompleteMotionGestureInputEvent;

class GameKeyCompleteMotionGestureInputEventFactory : JObjectBase
{
    alias LogUtil = org_allbinary_logic_communication_log_LogUtil.LogUtil;
    alias StringMaker = org_allbinary_logic_string_StringMaker.StringMaker;
    alias CommonLabels = org_allbinary_string_CommonLabels.CommonLabels;
    alias BasicArrayList = org_allbinary_util_BasicArrayList.BasicArrayList;
    alias BasicArrayListD = org_allbinary_util_BasicArrayListD.BasicArrayListD;
    alias GameKeyCompleteMotionGestureInputEvent = org_allbinary_game_input_motion_action_GameKeyCompleteMotionGestureInputEvent.GameKeyCompleteMotionGestureInputEvent;
    LogUtil logUtil;
    private BasicArrayList eventList;
    private static __gshared GameKeyCompleteMotionGestureInputEventFactory jcell_SINGLETON;
    private static ref GameKeyCompleteMotionGestureInputEventFactory SINGLETON() { jclinit(); return jcell_SINGLETON; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_SINGLETON = new GameKeyCompleteMotionGestureInputEventFactory();
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_GameKeyCompleteMotionGestureInputEventFactory()
{
    this.logUtil = LogUtil.getInstance();
    this.eventList = new BasicArrayListD();
}

this()
{
    this.jfields_GameKeyCompleteMotionGestureInputEventFactory();
}
    

    static GameKeyCompleteMotionGestureInputEventFactory getInstance()
    {
        return GameKeyCompleteMotionGestureInputEventFactory.SINGLETON;
    }
    

    void add(GameKeyCompleteMotionGestureInputEvent gameKeyCompleteMotionGestureInputEvent)
    {
        this.eventList.add(gameKeyCompleteMotionGestureInputEvent);
    }
    

    void updateAll()
    {
        this.logUtil.putF(jstr(new StringMaker().append(CommonLabels.getInstance().START_LABEL).appendint(this.eventList.size())), this, "updateAll");
        for (int index = this.eventList.size() - 1; index >= 0; index--) {
            GameKeyCompleteMotionGestureInputEvent gameKeyCompleteMotionGestureInputEvent = jcast!(GameKeyCompleteMotionGestureInputEvent)(this.eventList.objectArray[index]);
            gameKeyCompleteMotionGestureInputEvent.update();
        }
    }
}

