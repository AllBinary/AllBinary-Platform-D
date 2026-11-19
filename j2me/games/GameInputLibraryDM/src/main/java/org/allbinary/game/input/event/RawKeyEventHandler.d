/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2022 AllBinary 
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
module org_allbinary_game_input_event_RawKeyEventHandler;

import jall;
static import org_allbinary_logic_communication_log_LogUtil;
static import org_allbinary_logic_string_StringMaker;
static import org_allbinary_logic_util_event_EventStrings;
static import org_allbinary_string_CommonStrings;
static import org_allbinary_util_BasicArrayList;
static import org_allbinary_util_BasicArrayListD;
static import org_allbinary_game_input_event_RawKeyEventListener;

class RawKeyEventHandler : JObjectBase
{
    alias LogUtil = org_allbinary_logic_communication_log_LogUtil.LogUtil;
    alias StringMaker = org_allbinary_logic_string_StringMaker.StringMaker;
    alias EventStrings = org_allbinary_logic_util_event_EventStrings.EventStrings;
    alias CommonStrings = org_allbinary_string_CommonStrings.CommonStrings;
    alias BasicArrayList = org_allbinary_util_BasicArrayList.BasicArrayList;
    alias BasicArrayListD = org_allbinary_util_BasicArrayListD.BasicArrayListD;
    alias RawKeyEventListener = org_allbinary_game_input_event_RawKeyEventListener.RawKeyEventListener;
    LogUtil logUtil;
    BasicArrayList eventListenerInterfaceList;
    private static __gshared RawKeyEventHandler jcell_instance;
    private static ref RawKeyEventHandler instance() { jclinit(); return jcell_instance; }
    enum string TOTAL_LISTENERS = "Total Listeners: ";
    enum string LISTENER_LABEL = " Listener: ";
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new RawKeyEventHandler();
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_RawKeyEventHandler()
{
    this.logUtil = LogUtil.getInstance();
}
    

    static RawKeyEventHandler getInstance()
    {
        return RawKeyEventHandler.instance;
    }
    

    this()
    {
        this.jfields_RawKeyEventHandler();
        this.eventListenerInterfaceList = new BasicArrayListD();
    }
    

    void removeAllListeners()
    {
        this.eventListenerInterfaceList = new BasicArrayListD();
    }
    

    void addListeners(BasicArrayList vector)
    {
        RawKeyEventListener eventListenerInterface;
        int size = vector.size();
        for (int index = 0; index < size; index++) {
            eventListenerInterface = jcast!(RawKeyEventListener)(vector.get(index));
            this.addListener(eventListenerInterface);
        }
    }
    

    void addListenerSingleThreaded(RawKeyEventListener eventListenerInterface)
    {
        if (!this.eventListenerInterfaceList.contains(eventListenerInterface)) {
            this.eventListenerInterfaceList.add(eventListenerInterface);
        }
    }
    

    void addListener(RawKeyEventListener eventListenerInterface)
    {
        if (!this.eventListenerInterfaceList.contains(eventListenerInterface)) {
            this.eventListenerInterfaceList.add(eventListenerInterface);
        }
    }
    

    void removeListenerSingleThreaded(RawKeyEventListener eventListenerInterface)
    {
        this.eventListenerInterfaceList.remove(eventListenerInterface);
    }
    

    void removeListener(RawKeyEventListener eventListenerInterface)
    {
        this.eventListenerInterfaceList.remove(eventListenerInterface);
    }
    

    void fireEvent(int keyCode, int deviceId, bool repeated)
    {
        RawKeyEventListener eventListenerInterface;
        int index = 0;
        while (index < this.eventListenerInterfaceList.size()) {
            try {
                eventListenerInterface = jcast!(RawKeyEventListener)(this.eventListenerInterfaceList.get(index));
                this.process(keyCode, deviceId, repeated, eventListenerInterface);
            } catch (JException e) {
                CommonStrings commonStrings = CommonStrings.getInstance();
                this.logUtil.put(commonStrings.EXCEPTION, this, EventStrings.getInstance().FIRE_EVENT, e);
            }
            index++;
        }
    }
    

    void process(int keyCode, int deviceId, bool repeated, RawKeyEventListener eventListenerInterface)
    {
        eventListenerInterface.onEventRaw(keyCode, deviceId, repeated);
    }
    

    BasicArrayList getEventListenerInterfaceListP()
    {
        return this.eventListenerInterfaceList;
    }
    

    override string toString()
    {
        StringMaker stringBuffer = new StringMaker();
        stringBuffer.append(RawKeyEventHandler.TOTAL_LISTENERS);
        stringBuffer.appendint(this.eventListenerInterfaceList.size());
        RawKeyEventListener eventListenerInterface;
        int index = 0;
        while (index < this.eventListenerInterfaceList.size()) {
            try {
                eventListenerInterface = jcast!(RawKeyEventListener)(this.eventListenerInterfaceList.get(index));
                stringBuffer.append(RawKeyEventHandler.LISTENER_LABEL);
                stringBuffer.append(jstr(eventListenerInterface));
            } catch (JException e) {
                CommonStrings commonStrings = CommonStrings.getInstance();
                this.logUtil.put(commonStrings.EXCEPTION, this, commonStrings.TOSTRING, e);
            }
            index++;
        }
        return jstr(stringBuffer);
    }
}

