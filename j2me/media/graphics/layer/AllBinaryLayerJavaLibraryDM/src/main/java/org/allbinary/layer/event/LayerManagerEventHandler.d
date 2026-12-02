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
module org_allbinary_layer_event_LayerManagerEventHandler;

import jall;
static import org_allbinary_logic_util_event_AllBinaryEventObject;
static import org_allbinary_logic_util_event_EventListenerInterface;
static import org_allbinary_logic_util_event_EventStrings;
static import org_allbinary_logic_util_event_handler_BasicEventHandler;
static import org_allbinary_util_BasicArrayList;
static import org_allbinary_util_BasicArrayListD;
static import org_allbinary_layer_event_LayerManagerEventListener;
static import org_allbinary_layer_event_LayerManagerEvent;
static import org_allbinary_layer_event_LayerManagerEventListenerInterface;

class LayerManagerEventHandler : org_allbinary_logic_util_event_handler_BasicEventHandler.BasicEventHandler
{
    alias AllBinaryEventObject = org_allbinary_logic_util_event_AllBinaryEventObject.AllBinaryEventObject;
    alias EventListenerInterface = org_allbinary_logic_util_event_EventListenerInterface.EventListenerInterface;
    alias EventStrings = org_allbinary_logic_util_event_EventStrings.EventStrings;
    alias BasicEventHandler = org_allbinary_logic_util_event_handler_BasicEventHandler.BasicEventHandler;
    alias BasicArrayList = org_allbinary_util_BasicArrayList.BasicArrayList;
    alias BasicArrayListD = org_allbinary_util_BasicArrayListD.BasicArrayListD;
    alias LayerManagerEventListener = org_allbinary_layer_event_LayerManagerEventListener.LayerManagerEventListener;
    alias LayerManagerEvent = org_allbinary_layer_event_LayerManagerEvent.LayerManagerEvent;
    alias LayerManagerEventListenerInterface = org_allbinary_layer_event_LayerManagerEventListenerInterface.LayerManagerEventListenerInterface;
    private BasicArrayList list;
    string CREATE = "Create";
    string DELETE = "Delete";
    private static __gshared LayerManagerEventHandler jcell_instance;
    private static ref LayerManagerEventHandler instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new LayerManagerEventHandler();
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_LayerManagerEventHandler()
{
    this.list = new BasicArrayListD();
}
    static if (__traits(hasMember, org_allbinary_logic_util_event_handler_BasicEventHandler.BasicEventHandler, "removeAllListeners") && __traits(getOverloads, org_allbinary_logic_util_event_handler_BasicEventHandler.BasicEventHandler, "removeAllListeners").length > 0) alias removeAllListeners = org_allbinary_logic_util_event_handler_BasicEventHandler.BasicEventHandler.removeAllListeners;
    static if (__traits(hasMember, org_allbinary_logic_util_event_handler_BasicEventHandler.BasicEventHandler, "removeListener") && __traits(getOverloads, org_allbinary_logic_util_event_handler_BasicEventHandler.BasicEventHandler, "removeListener").length > 0) alias removeListener = org_allbinary_logic_util_event_handler_BasicEventHandler.BasicEventHandler.removeListener;
    static if (__traits(hasMember, org_allbinary_logic_util_event_handler_BasicEventHandler.BasicEventHandler, "fireEvent") && __traits(getOverloads, org_allbinary_logic_util_event_handler_BasicEventHandler.BasicEventHandler, "fireEvent").length > 0) alias fireEvent = org_allbinary_logic_util_event_handler_BasicEventHandler.BasicEventHandler.fireEvent;
    static if (__traits(hasMember, org_allbinary_logic_util_event_handler_BasicEventHandler.BasicEventHandler, "process") && __traits(getOverloads, org_allbinary_logic_util_event_handler_BasicEventHandler.BasicEventHandler, "process").length > 0) alias process = org_allbinary_logic_util_event_handler_BasicEventHandler.BasicEventHandler.process;
    

    static LayerManagerEventHandler getInstance()
    {
        return LayerManagerEventHandler.instance;
    }
    

    this()
    {
        this.jfields_LayerManagerEventHandler();
    }
    

    void addListener(LayerManagerEventListener layerManagerEventListener)
    {
        if (!this.list.contains(layerManagerEventListener)) {
            this.list.add(layerManagerEventListener);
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
                LayerManagerEventListener layerManagerEventListener = jcast!(LayerManagerEventListener)(this.list.objectArray[index]);
                layerManagerEventListener.onCreateLayerManagerEvent(jcast!(LayerManagerEvent)(eventObject));
            } catch (JException e) {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, EventStrings.getInstance().FIRE_EVENT, e);
            }
        }
        super.fireEvent(eventObject);
    }
    

    void fireDeleteEvent(AllBinaryEventObject eventObject)
    {
        for (int index = this.list.size(); --index >= 0; ) {
            try {
                LayerManagerEventListener layerManagerEventListener = jcast!(LayerManagerEventListener)(this.list.objectArray[index]);
                layerManagerEventListener.onDeleteLayerManagerEvent(jcast!(LayerManagerEvent)(eventObject));
            } catch (JException e) {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, EventStrings.getInstance().FIRE_EVENT, e);
            }
        }
        BasicArrayList eventListenerInterfaceList = this.eventListenerInterfaceList;
        EventListenerInterface eventListenerInterface;
        LayerManagerEventListenerInterface layerManagerEventListenerInterface;
        int listenerIndex = 0;
        while (listenerIndex < eventListenerInterfaceList.size()) {
            try {
                eventListenerInterface = jcast!(EventListenerInterface)(eventListenerInterfaceList.objectArray[listenerIndex]);
                layerManagerEventListenerInterface = (jcast!(LayerManagerEventListenerInterface)(eventListenerInterface));
                layerManagerEventListenerInterface.onDeleteLayerManagerEvent(jcast!(LayerManagerEvent)(eventObject));
            } catch (JException e) {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, EventStrings.getInstance().FIRE_EVENT, e);
            }
            listenerIndex++;
        }
    }
    

    override void process(AllBinaryEventObject eventObject, EventListenerInterface eventListenerInterface)
    {
        LayerManagerEventListenerInterface layerManagerEventListenerInterface = (jcast!(LayerManagerEventListenerInterface)(eventListenerInterface));
        layerManagerEventListenerInterface.onCreateLayerManagerEvent(jcast!(LayerManagerEvent)(eventObject));
    }
}

