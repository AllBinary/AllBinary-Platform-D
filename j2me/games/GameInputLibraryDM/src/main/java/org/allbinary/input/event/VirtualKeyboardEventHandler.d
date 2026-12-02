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
module org_allbinary_input_event_VirtualKeyboardEventHandler;

import jall;
static import org_allbinary_logic_java_bool_BooleanFactory;
static import org_allbinary_logic_util_event_AllBinaryEventObject;
static import org_allbinary_logic_util_event_EventListenerInterface;
static import org_allbinary_logic_util_event_handler_BasicEventHandler;
static import org_allbinary_input_event_VirtualKeyboardEvent;
static import org_allbinary_input_event_VirtualKeyboardEventListenerInterface;

class VirtualKeyboardEventHandler : org_allbinary_logic_util_event_handler_BasicEventHandler.BasicEventHandler
{
    alias BooleanFactory = org_allbinary_logic_java_bool_BooleanFactory.BooleanFactory;
    alias AllBinaryEventObject = org_allbinary_logic_util_event_AllBinaryEventObject.AllBinaryEventObject;
    alias EventListenerInterface = org_allbinary_logic_util_event_EventListenerInterface.EventListenerInterface;
    alias BasicEventHandler = org_allbinary_logic_util_event_handler_BasicEventHandler.BasicEventHandler;
    alias VirtualKeyboardEvent = org_allbinary_input_event_VirtualKeyboardEvent.VirtualKeyboardEvent;
    alias VirtualKeyboardEventListenerInterface = org_allbinary_input_event_VirtualKeyboardEventListenerInterface.VirtualKeyboardEventListenerInterface;
    VirtualKeyboardEvent SHOW_EVENT;
    VirtualKeyboardEvent HIDE_EVENT;
    private static __gshared VirtualKeyboardEventHandler jcell_gameKeyEventHandler;
    private static ref VirtualKeyboardEventHandler gameKeyEventHandler() { jclinit(); return jcell_gameKeyEventHandler; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_gameKeyEventHandler = new VirtualKeyboardEventHandler();
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_VirtualKeyboardEventHandler()
{
    this.SHOW_EVENT = new VirtualKeyboardEvent(BooleanFactory.getInstance().TRUE);
    this.HIDE_EVENT = new VirtualKeyboardEvent(BooleanFactory.getInstance().FALSE);
}
    static if (__traits(hasMember, org_allbinary_logic_util_event_handler_BasicEventHandler.BasicEventHandler, "process") && __traits(getOverloads, org_allbinary_logic_util_event_handler_BasicEventHandler.BasicEventHandler, "process").length > 0) alias process = org_allbinary_logic_util_event_handler_BasicEventHandler.BasicEventHandler.process;
    

    this()
    {
        this.jfields_VirtualKeyboardEventHandler();
    }
    

    static VirtualKeyboardEventHandler getInstance()
    {
        return VirtualKeyboardEventHandler.gameKeyEventHandler;
    }
    

    override void process(AllBinaryEventObject eventObject, EventListenerInterface eventListenerInterface)
    {
        VirtualKeyboardEventListenerInterface virtualKeyboardEventListenerInterface = jcast!(VirtualKeyboardEventListenerInterface)(eventListenerInterface);
        virtualKeyboardEventListenerInterface.onVirtualKeyboardEvent(jcast!(VirtualKeyboardEvent)(eventObject));
    }
    

    void open()
    {
        try {
            Thread.sleep(120);
            this.fireEvent(this.SHOW_EVENT);
        } catch (JException e) {
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "open", e);
        }
    }
    

    void close()
    {
        try {
            Thread.sleep(120);
            this.fireEvent(this.HIDE_EVENT);
        } catch (JException e) {
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.CLOSE, e);
        }
    }
}

