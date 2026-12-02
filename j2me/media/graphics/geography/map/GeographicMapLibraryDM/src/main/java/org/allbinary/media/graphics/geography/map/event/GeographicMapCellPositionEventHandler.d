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
module org_allbinary_media_graphics_geography_map_event_GeographicMapCellPositionEventHandler;

import jall;
static import org_allbinary_util_BasicArrayList;
static import org_allbinary_util_BasicArrayListD;
static import org_allbinary_game_layer_geographic_map_MiniMapLayer;
static import org_allbinary_logic_util_event_AllBinaryEventObject;
static import org_allbinary_logic_util_event_EventListenerInterface;
static import org_allbinary_logic_util_event_EventStrings;
static import org_allbinary_logic_util_event_handler_BasicEventHandler;
static import org_allbinary_media_graphics_geography_map_event_GeographicMapCellPositionEvent;
static import org_allbinary_media_graphics_geography_map_event_GeographicMapCellPositionEventListenerInterface;

class GeographicMapCellPositionEventHandler : org_allbinary_logic_util_event_handler_BasicEventHandler.BasicEventHandler
{
    alias BasicArrayList = org_allbinary_util_BasicArrayList.BasicArrayList;
    alias BasicArrayListD = org_allbinary_util_BasicArrayListD.BasicArrayListD;
    alias MiniMapLayer = org_allbinary_game_layer_geographic_map_MiniMapLayer.MiniMapLayer;
    alias AllBinaryEventObject = org_allbinary_logic_util_event_AllBinaryEventObject.AllBinaryEventObject;
    alias EventListenerInterface = org_allbinary_logic_util_event_EventListenerInterface.EventListenerInterface;
    alias EventStrings = org_allbinary_logic_util_event_EventStrings.EventStrings;
    alias BasicEventHandler = org_allbinary_logic_util_event_handler_BasicEventHandler.BasicEventHandler;
    alias GeographicMapCellPositionEvent = org_allbinary_media_graphics_geography_map_event_GeographicMapCellPositionEvent.GeographicMapCellPositionEvent;
    alias GeographicMapCellPositionEventListenerInterface = org_allbinary_media_graphics_geography_map_event_GeographicMapCellPositionEventListenerInterface.GeographicMapCellPositionEventListenerInterface;
    private BasicArrayList list;
    private static __gshared GeographicMapCellPositionEventHandler jcell_instance;
    private static ref GeographicMapCellPositionEventHandler instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new GeographicMapCellPositionEventHandler();
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_GeographicMapCellPositionEventHandler()
{
    this.list = new BasicArrayListD();
}
    static if (__traits(hasMember, org_allbinary_logic_util_event_handler_BasicEventHandler.BasicEventHandler, "removeAllListeners") && __traits(getOverloads, org_allbinary_logic_util_event_handler_BasicEventHandler.BasicEventHandler, "removeAllListeners").length > 0) alias removeAllListeners = org_allbinary_logic_util_event_handler_BasicEventHandler.BasicEventHandler.removeAllListeners;
    static if (__traits(hasMember, org_allbinary_logic_util_event_handler_BasicEventHandler.BasicEventHandler, "removeListener") && __traits(getOverloads, org_allbinary_logic_util_event_handler_BasicEventHandler.BasicEventHandler, "removeListener").length > 0) alias removeListener = org_allbinary_logic_util_event_handler_BasicEventHandler.BasicEventHandler.removeListener;
    static if (__traits(hasMember, org_allbinary_logic_util_event_handler_BasicEventHandler.BasicEventHandler, "fireEvent") && __traits(getOverloads, org_allbinary_logic_util_event_handler_BasicEventHandler.BasicEventHandler, "fireEvent").length > 0) alias fireEvent = org_allbinary_logic_util_event_handler_BasicEventHandler.BasicEventHandler.fireEvent;
    static if (__traits(hasMember, org_allbinary_logic_util_event_handler_BasicEventHandler.BasicEventHandler, "process") && __traits(getOverloads, org_allbinary_logic_util_event_handler_BasicEventHandler.BasicEventHandler, "process").length > 0) alias process = org_allbinary_logic_util_event_handler_BasicEventHandler.BasicEventHandler.process;
    

    static GeographicMapCellPositionEventHandler getInstance()
    {
        return GeographicMapCellPositionEventHandler.instance;
    }
    

    this()
    {
        this.jfields_GeographicMapCellPositionEventHandler();
    }
    

    void addListener(MiniMapLayer miniMapLayer)
    {
        if (!this.list.contains(miniMapLayer)) {
            this.list.add(miniMapLayer);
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
                MiniMapLayer miniMapLayer = jcast!(MiniMapLayer)(this.list.get(index));
                miniMapLayer.onGeographicMapCellPositionEvent(jcast!(GeographicMapCellPositionEvent)(eventObject));
            } catch (JException e) {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, EventStrings.getInstance().FIRE_EVENT, e);
            }
        }
        super.fireEvent(eventObject);
    }
    

    void fireRemoveEvent(AllBinaryEventObject eventObject)
    {
        BasicArrayList list = this.eventListenerInterfaceList;
        for (int index = this.list.size(); --index >= 0; ) {
            try {
                MiniMapLayer miniMapLayer = jcast!(MiniMapLayer)(this.list.get(index));
                miniMapLayer.onRemoveGeographicMapCellPositionEvent(jcast!(GeographicMapCellPositionEvent)(eventObject));
            } catch (JException e) {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, EventStrings.getInstance().FIRE_EVENT, e);
            }
        }
        EventListenerInterface eventListenerInterface;
        GeographicMapCellPositionEventListenerInterface geographicMapCellPositionEventListenerInterface;
        int size = list.size();
        for (int index = 0; index < size; index++) {
            try {
                eventListenerInterface = jcast!(EventListenerInterface)(list.get(index));
                geographicMapCellPositionEventListenerInterface = (jcast!(GeographicMapCellPositionEventListenerInterface)(eventListenerInterface));
                geographicMapCellPositionEventListenerInterface.onRemoveGeographicMapCellPositionEvent(jcast!(GeographicMapCellPositionEvent)(eventObject));
            } catch (JException e) {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, EventStrings.getInstance().FIRE_EVENT, e);
            }
        }
    }
    

    override void process(AllBinaryEventObject eventObject, EventListenerInterface eventListenerInterface)
    {
        GeographicMapCellPositionEventListenerInterface geographicMapCellPositionEventListenerInterface = (jcast!(GeographicMapCellPositionEventListenerInterface)(eventListenerInterface));
        geographicMapCellPositionEventListenerInterface.onGeographicMapCellPositionEvent(jcast!(GeographicMapCellPositionEvent)(eventObject));
    }
}

