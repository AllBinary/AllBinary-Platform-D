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
static import org_allbinary_logic_string_StringUtil;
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
    alias StringUtil = org_allbinary_logic_string_StringUtil.StringUtil;
    alias AllBinaryEventObject = org_allbinary_logic_util_event_AllBinaryEventObject.AllBinaryEventObject;
    alias EventListenerInterface = org_allbinary_logic_util_event_EventListenerInterface.EventListenerInterface;
    alias EventStrings = org_allbinary_logic_util_event_EventStrings.EventStrings;
    alias CommonStrings = org_allbinary_string_CommonStrings.CommonStrings;
    alias BasicArrayList = org_allbinary_util_BasicArrayList.BasicArrayList;
    alias BasicArrayListD = org_allbinary_util_BasicArrayListD.BasicArrayListD;
    alias BasicEventHandlerInterface = org_allbinary_logic_util_event_handler_BasicEventHandlerInterface.BasicEventHandlerInterface;
    LogUtil logUtil;
    private BasicArrayList eventListenerInterfaceList;
    enum string PERFORMANCE_MESSAGE = "Use Custom onEvent Methods for needed optimization";

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_BasicEventHandler()
{
    this.logUtil = LogUtil.getInstance();
}
    

    this()
    {
        this.jfields_BasicEventHandler();
        this.eventListenerInterfaceList = new BasicArrayListD();
    }
    

    override string toString()
    {
        StringMaker stringBuffer = new StringMaker();
        string LISTENER = " Listener: ";
        stringBuffer.append("Total Listeners: ");
        stringBuffer.appendint(this.eventListenerInterfaceList.size());
        EventListenerInterface eventListenerInterface;
        int index = 0;
        while (index < this.eventListenerInterfaceList.size()) {
            try {
                eventListenerInterface = jcast!(EventListenerInterface)(this.eventListenerInterfaceList.objectArray[index]);
                stringBuffer.append(LISTENER);
                stringBuffer.append(StringUtil.getInstance().toString(eventListenerInterface));
            } catch (JException e) {
                CommonStrings commonStrings = CommonStrings.getInstance();
                this.logUtil.put(commonStrings.EXCEPTION, this, commonStrings.TOSTRING, e);
            }
            index++;
        }
        return jstr(stringBuffer);
    }
    

    void removeAllListeners()
    {
        this.eventListenerInterfaceList = new BasicArrayListD();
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
        int index = 0;
        EventListenerInterface eventListenerInterface;
        while (index < this.eventListenerInterfaceList.size()) {
            try {
                eventListenerInterface = jcast!(EventListenerInterface)(this.eventListenerInterfaceList.objectArray[index]);
                this.process(eventObject, eventListenerInterface);
            } catch (JException e) {
                CommonStrings commonStrings = CommonStrings.getInstance();
                this.logUtil.put(commonStrings.EXCEPTION, this, EventStrings.getInstance().FIRE_EVENT, e);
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
}

