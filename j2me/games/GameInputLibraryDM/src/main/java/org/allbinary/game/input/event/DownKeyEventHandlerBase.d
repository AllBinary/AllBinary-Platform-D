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
module org_allbinary_game_input_event_DownKeyEventHandlerBase;

import jall;
static import org_allbinary_game_input_PlayerGameInput;
static import org_allbinary_logic_string_StringMaker;
static import org_allbinary_logic_util_event_EventListenerInterface;
static import org_allbinary_logic_util_event_EventStrings;
static import org_allbinary_logic_util_event_handler_BasicEventHandler;
static import org_allbinary_util_BasicArrayList;
static import org_allbinary_util_BasicArrayListD;
static import org_allbinary_game_input_event_GameKeyEvent;
static import org_allbinary_game_input_event_DownKeyEventListenerInterface;

class DownKeyEventHandlerBase : org_allbinary_logic_util_event_handler_BasicEventHandler.BasicEventHandler
{
    alias PlayerGameInput = org_allbinary_game_input_PlayerGameInput.PlayerGameInput;
    alias StringMaker = org_allbinary_logic_string_StringMaker.StringMaker;
    alias EventListenerInterface = org_allbinary_logic_util_event_EventListenerInterface.EventListenerInterface;
    alias EventStrings = org_allbinary_logic_util_event_EventStrings.EventStrings;
    alias BasicEventHandler = org_allbinary_logic_util_event_handler_BasicEventHandler.BasicEventHandler;
    alias BasicArrayList = org_allbinary_util_BasicArrayList.BasicArrayList;
    alias BasicArrayListD = org_allbinary_util_BasicArrayListD.BasicArrayListD;
    alias GameKeyEvent = org_allbinary_game_input_event_GameKeyEvent.GameKeyEvent;
    alias DownKeyEventListenerInterface = org_allbinary_game_input_event_DownKeyEventListenerInterface.DownKeyEventListenerInterface;
    private BasicArrayList list;
    enum string TOTAL_LISTENERS = " Total PlayerGameInput Listeners: ";
    enum string LISTENER_LABEL = " PlayerGameInput Listener: ";

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_DownKeyEventHandlerBase()
{
    this.list = new BasicArrayListD();
}
    static if (__traits(hasMember, org_allbinary_logic_util_event_handler_BasicEventHandler.BasicEventHandler, "removeAllListeners") && __traits(getOverloads, org_allbinary_logic_util_event_handler_BasicEventHandler.BasicEventHandler, "removeAllListeners").length > 0) alias removeAllListeners = org_allbinary_logic_util_event_handler_BasicEventHandler.BasicEventHandler.removeAllListeners;
    static if (__traits(hasMember, org_allbinary_logic_util_event_handler_BasicEventHandler.BasicEventHandler, "removeListenerSingleThreaded") && __traits(getOverloads, org_allbinary_logic_util_event_handler_BasicEventHandler.BasicEventHandler, "removeListenerSingleThreaded").length > 0) alias removeListenerSingleThreaded = org_allbinary_logic_util_event_handler_BasicEventHandler.BasicEventHandler.removeListenerSingleThreaded;
    static if (__traits(hasMember, org_allbinary_logic_util_event_handler_BasicEventHandler.BasicEventHandler, "removeListener") && __traits(getOverloads, org_allbinary_logic_util_event_handler_BasicEventHandler.BasicEventHandler, "removeListener").length > 0) alias removeListener = org_allbinary_logic_util_event_handler_BasicEventHandler.BasicEventHandler.removeListener;
    static if (__traits(hasMember, org_allbinary_logic_util_event_handler_BasicEventHandler.BasicEventHandler, "toString") && __traits(getOverloads, org_allbinary_logic_util_event_handler_BasicEventHandler.BasicEventHandler, "toString").length > 0) alias toString = org_allbinary_logic_util_event_handler_BasicEventHandler.BasicEventHandler.toString;
    

    this()
    {
        this.jfields_DownKeyEventHandlerBase();
    }
    

    void addListener(PlayerGameInput playerGameInput)
    {
        if (!this.list.contains(playerGameInput)) {
            this.list.add(playerGameInput);
        }
    }
    

    override void removeAllListeners()
    {
        this.list.clear();
        super.removeAllListeners();
    }
    

    override void removeListenerSingleThreaded(EventListenerInterface eventListenerInterface)
    {
        this.list.remove(eventListenerInterface);
        super.removeListenerSingleThreaded(eventListenerInterface);
    }
    

    override void removeListener(EventListenerInterface eventListenerInterface)
    {
        this.list.remove(eventListenerInterface);
        super.removeListener(eventListenerInterface);
    }
    

    void fireEventI(Integer eventObject)
    {
        for (int index = this.list.size(); --index >= 0; ) {
            try {
                PlayerGameInput playerGameInput = jcast!(PlayerGameInput)(this.list.objectArray[index]);
                playerGameInput.onDownKey(eventObject);
            } catch (JException e) {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, EventStrings.getInstance().FIRE_EVENT, e);
            }
        }
        int index = 0;
        EventListenerInterface eventListenerInterface;
        while (index < this.eventListenerInterfaceList.size()) {
            try {
                eventListenerInterface = jcast!(EventListenerInterface)(this.eventListenerInterfaceList.get(index));
                this.processI(eventObject, eventListenerInterface);
            } catch (JException e) {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, EventStrings.getInstance().FIRE_EVENT, e);
            }
            index++;
        }
    }
    

    void fireEventForGameKeyEvent(GameKeyEvent eventObject)
    {
        int size = this.list.size();
        for (int index = size; --index >= 0; ) {
            try {
                PlayerGameInput playerGameInput = jcast!(PlayerGameInput)(this.list.objectArray[index]);
                playerGameInput.onDownKeyEvent(eventObject);
            } catch (JException e) {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, EventStrings.getInstance().FIRE_EVENT, e);
            }
        }
        int index = 0;
        EventListenerInterface eventListenerInterface;
        while (index < this.eventListenerInterfaceList.size()) {
            try {
                eventListenerInterface = jcast!(EventListenerInterface)(this.eventListenerInterfaceList.get(index));
                this.processEvent(eventObject, eventListenerInterface);
            } catch (JException e) {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, EventStrings.getInstance().FIRE_EVENT, e);
            }
            index++;
        }
    }
    

    void processI(Integer eventObject, EventListenerInterface eventListenerInterface)
    {
        DownKeyEventListenerInterface downKeyEventListenerInterface = jcast!(DownKeyEventListenerInterface)(eventListenerInterface);
        downKeyEventListenerInterface.onDownKey(eventObject);
    }
    

    void processEvent(GameKeyEvent eventObject, EventListenerInterface eventListenerInterface)
    {
        DownKeyEventListenerInterface downKeyEventListenerInterface = jcast!(DownKeyEventListenerInterface)(eventListenerInterface);
        downKeyEventListenerInterface.onDownKeyEvent(eventObject);
    }
    

    override string toString()
    {
        StringMaker stringBuffer = new StringMaker();
        stringBuffer.append(super.toString());
        stringBuffer.append(DownKeyEventHandlerBase.TOTAL_LISTENERS);
        stringBuffer.appendint(this.list.size());
        EventListenerInterface eventListenerInterface;
        for (int index = 0; index < this.list.size(); index++) {
            try {
                eventListenerInterface = jcast!(EventListenerInterface)(this.list.get(index));
                stringBuffer.append(DownKeyEventHandlerBase.LISTENER_LABEL);
                stringBuffer.append(jstr(eventListenerInterface));
            } catch (JException e) {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.TOSTRING, e);
            }
        }
        return jstr(stringBuffer);
    }
}

