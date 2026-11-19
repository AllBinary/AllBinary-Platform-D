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
module org_allbinary_logic_util_event_handler_BasicEventHandler;

import jall;
static import org_allbinary_logic_communication_log_LogUtil;
static import org_allbinary_logic_string_StringMaker;
static import org_allbinary_logic_util_event_AllBinaryEventObject;
static import org_allbinary_logic_util_event_EventListenerInterface;
static import org_allbinary_logic_util_event_EventStrings;
static import org_allbinary_string_CommonStrings;
static import org_allbinary_util_BasicArrayList;
static import org_allbinary_util_BasicArrayListD;
static import org_allbinary_logic_util_event_handler_BasicEventHandlerInterface;

class BasicEventHandler : JObjectBase, org_allbinary_logic_util_event_handler_BasicEventHandlerInterface.BasicEventHandlerInterface
{
    alias LogUtil = org_allbinary_logic_communication_log_LogUtil.LogUtil;
    alias StringMaker = org_allbinary_logic_string_StringMaker.StringMaker;
    alias AllBinaryEventObject = org_allbinary_logic_util_event_AllBinaryEventObject.AllBinaryEventObject;
    alias EventListenerInterface = org_allbinary_logic_util_event_EventListenerInterface.EventListenerInterface;
    alias EventStrings = org_allbinary_logic_util_event_EventStrings.EventStrings;
    alias CommonStrings = org_allbinary_string_CommonStrings.CommonStrings;
    alias BasicArrayList = org_allbinary_util_BasicArrayList.BasicArrayList;
    alias BasicArrayListD = org_allbinary_util_BasicArrayListD.BasicArrayListD;
    alias BasicEventHandlerInterface = org_allbinary_logic_util_event_handler_BasicEventHandlerInterface.BasicEventHandlerInterface;
    LogUtil logUtil;
    CommonStrings commonStrings;
    private EventStrings eventStrings;
    BasicArrayList eventListenerInterfaceList;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_BasicEventHandler()
{
    this.logUtil = LogUtil.getInstance();
    this.commonStrings = CommonStrings.getInstance();
    this.eventStrings = EventStrings.getInstance();
}
    

    this()
    {
        this.jfields_BasicEventHandler();
        this.eventListenerInterfaceList = new BasicArrayListD();
    }
    

    void removeAllListeners()
    {
        this.eventListenerInterfaceList = new BasicArrayListD();
    }
    

    void addListeners(BasicArrayList vector)
    {
        EventListenerInterface eventListenerInterface;
        int size = vector.size();
        for (int index = 0; index < size; index++) {
            eventListenerInterface = jcast!(EventListenerInterface)(vector.get(index));
            this.addListenerInterface(eventListenerInterface);
        }
    }
    

    void removeListeners(BasicArrayList vector)
    {
        EventListenerInterface eventListenerInterface;
        int size = vector.size();
        for (int index = 0; index < size; index++) {
            eventListenerInterface = jcast!(EventListenerInterface)(vector.get(index));
            this.removeListener(eventListenerInterface);
        }
    }
    

    void addListenerSingleThreaded(EventListenerInterface eventListenerInterface)
    {
        if (!this.eventListenerInterfaceList.contains(eventListenerInterface)) {
            this.eventListenerInterfaceList.add(eventListenerInterface);
        }
    }
    

    void addListenerInterface(EventListenerInterface eventListenerInterface)
    {
        if (!this.eventListenerInterfaceList.contains(eventListenerInterface)) {
            this.eventListenerInterfaceList.add(eventListenerInterface);
        }
    }
    

    void removeListenerSingleThreaded(EventListenerInterface eventListenerInterface)
    {
        this.eventListenerInterfaceList.remove(eventListenerInterface);
    }
    

    void removeListener(EventListenerInterface eventListenerInterface)
    {
        this.eventListenerInterfaceList.remove(eventListenerInterface);
    }
    

    void fireEvent(AllBinaryEventObject eventObject)
    {
        EventListenerInterface eventListenerInterface;
        int index = 0;
        while (index < this.eventListenerInterfaceList.size()) {
            try {
                eventListenerInterface = jcast!(EventListenerInterface)(this.eventListenerInterfaceList.get(index));
                this.process(eventObject, eventListenerInterface);
            } catch (JException e) {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, this.eventStrings.FIRE_EVENT, e);
            }
            index++;
        }
    }
    

    void process(AllBinaryEventObject eventObject, EventListenerInterface eventListenerInterface)
    {
        eventListenerInterface.onEvent(eventObject);
    }
    

    BasicArrayList getEventListenerInterfaceListP()
    {
        return this.eventListenerInterfaceList;
    }
    

    override string toString()
    {
        StringMaker stringBuffer = new StringMaker();
        stringBuffer.append(this.eventStrings.TOTAL_LISTENERS);
        stringBuffer.appendint(this.eventListenerInterfaceList.size());
        EventListenerInterface eventListenerInterface;
        int index = 0;
        while (index < this.eventListenerInterfaceList.size()) {
            try {
                eventListenerInterface = jcast!(EventListenerInterface)(this.eventListenerInterfaceList.get(index));
                stringBuffer.append(this.eventStrings.LISTENER_LABEL);
                stringBuffer.append(jstr(eventListenerInterface));
            } catch (JException e) {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.TOSTRING, e);
            }
            index++;
        }
        return jstr(stringBuffer);
    }
}

