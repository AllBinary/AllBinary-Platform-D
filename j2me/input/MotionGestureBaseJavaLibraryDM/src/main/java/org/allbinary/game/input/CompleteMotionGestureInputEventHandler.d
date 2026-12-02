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
module org_allbinary_game_input_CompleteMotionGestureInputEventHandler;

import jall;
static import org_allbinary_logic_util_event_AllBinaryEventObject;
static import org_allbinary_logic_util_event_EventListenerInterface;
static import org_allbinary_logic_util_event_EventStrings;
static import org_allbinary_logic_util_event_handler_BasicEventHandler;
static import org_allbinary_util_BasicArrayList;
static import org_allbinary_util_BasicArrayListD;
static import org_allbinary_game_input_CompleteMotionGestureInputEventListener;
static import org_allbinary_game_input_CompleteMotionGestureInputEvent;
static import org_allbinary_game_input_CompleteMotionGestureInputEventListenerInterface;

class CompleteMotionGestureInputEventHandler : org_allbinary_logic_util_event_handler_BasicEventHandler.BasicEventHandler
{
    alias AllBinaryEventObject = org_allbinary_logic_util_event_AllBinaryEventObject.AllBinaryEventObject;
    alias EventListenerInterface = org_allbinary_logic_util_event_EventListenerInterface.EventListenerInterface;
    alias EventStrings = org_allbinary_logic_util_event_EventStrings.EventStrings;
    alias BasicEventHandler = org_allbinary_logic_util_event_handler_BasicEventHandler.BasicEventHandler;
    alias BasicArrayList = org_allbinary_util_BasicArrayList.BasicArrayList;
    alias BasicArrayListD = org_allbinary_util_BasicArrayListD.BasicArrayListD;
    alias CompleteMotionGestureInputEventListener = org_allbinary_game_input_CompleteMotionGestureInputEventListener.CompleteMotionGestureInputEventListener;
    alias CompleteMotionGestureInputEvent = org_allbinary_game_input_CompleteMotionGestureInputEvent.CompleteMotionGestureInputEvent;
    alias CompleteMotionGestureInputEventListenerInterface = org_allbinary_game_input_CompleteMotionGestureInputEventListenerInterface.CompleteMotionGestureInputEventListenerInterface;
    private BasicArrayList list;
    private static __gshared CompleteMotionGestureInputEventHandler jcell_SINGLETON;
    private static ref CompleteMotionGestureInputEventHandler SINGLETON() { jclinit(); return jcell_SINGLETON; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_SINGLETON = new CompleteMotionGestureInputEventHandler();
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_CompleteMotionGestureInputEventHandler()
{
    this.list = new BasicArrayListD();
}
    static if (__traits(hasMember, org_allbinary_logic_util_event_handler_BasicEventHandler.BasicEventHandler, "removeAllListeners") && __traits(getOverloads, org_allbinary_logic_util_event_handler_BasicEventHandler.BasicEventHandler, "removeAllListeners").length > 0) alias removeAllListeners = org_allbinary_logic_util_event_handler_BasicEventHandler.BasicEventHandler.removeAllListeners;
    static if (__traits(hasMember, org_allbinary_logic_util_event_handler_BasicEventHandler.BasicEventHandler, "removeListener") && __traits(getOverloads, org_allbinary_logic_util_event_handler_BasicEventHandler.BasicEventHandler, "removeListener").length > 0) alias removeListener = org_allbinary_logic_util_event_handler_BasicEventHandler.BasicEventHandler.removeListener;
    static if (__traits(hasMember, org_allbinary_logic_util_event_handler_BasicEventHandler.BasicEventHandler, "fireEvent") && __traits(getOverloads, org_allbinary_logic_util_event_handler_BasicEventHandler.BasicEventHandler, "fireEvent").length > 0) alias fireEvent = org_allbinary_logic_util_event_handler_BasicEventHandler.BasicEventHandler.fireEvent;
    static if (__traits(hasMember, org_allbinary_logic_util_event_handler_BasicEventHandler.BasicEventHandler, "process") && __traits(getOverloads, org_allbinary_logic_util_event_handler_BasicEventHandler.BasicEventHandler, "process").length > 0) alias process = org_allbinary_logic_util_event_handler_BasicEventHandler.BasicEventHandler.process;
    

    static CompleteMotionGestureInputEventHandler getInstance()
    {
        return CompleteMotionGestureInputEventHandler.SINGLETON;
    }
    

    this()
    {
        this.jfields_CompleteMotionGestureInputEventHandler();
    }
    

    void addListener(CompleteMotionGestureInputEventListener completeMotionGestureInputEventListener)
    {
        if (!this.list.contains(completeMotionGestureInputEventListener)) {
            this.list.add(completeMotionGestureInputEventListener);
        }
    }
    

    override void removeAllListeners()
    {
        this.list.clear();
        super.removeAllListeners();
    }
    

    override void removeListener(EventListenerInterface eventListenerInterface)
    {
        this.list.remove(eventListenerInterface);
        super.removeListener(eventListenerInterface);
    }
    

    override void fireEvent(AllBinaryEventObject eventObject)
    {
        for (int index = this.list.size(); --index >= 0; ) {
            try {
                CompleteMotionGestureInputEventListener completeMotionGestureInputEventListener = jcast!(CompleteMotionGestureInputEventListener)(this.list.objectArray[index]);
                completeMotionGestureInputEventListener.onCompleteMotionGestureInputEvent(jcast!(CompleteMotionGestureInputEvent)(eventObject));
            } catch (JException e) {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, EventStrings.getInstance().FIRE_EVENT, e);
            }
        }
        super.fireEvent(eventObject);
    }
    

    override void process(AllBinaryEventObject eventObject, EventListenerInterface eventListenerInterface)
    {
        CompleteMotionGestureInputEventListenerInterface completeMotionGestureInputEventListenerInterface = jcast!(CompleteMotionGestureInputEventListenerInterface)(eventListenerInterface);
        completeMotionGestureInputEventListenerInterface.onCompleteMotionGestureInputEvent(jcast!(CompleteMotionGestureInputEvent)(eventObject));
    }
}

