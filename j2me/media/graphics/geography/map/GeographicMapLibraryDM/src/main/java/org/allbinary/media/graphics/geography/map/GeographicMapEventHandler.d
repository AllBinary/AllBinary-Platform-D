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
module org_allbinary_media_graphics_geography_map_GeographicMapEventHandler;

import jall;
static import org_allbinary_game_layer_AllBinaryGameLayer;
static import org_allbinary_logic_util_event_EventListenerInterface;
static import org_allbinary_logic_util_event_handler_BasicEventHandler;
static import org_allbinary_logic_util_event_EventStrings;
static import org_allbinary_util_BasicArrayList;
static import org_allbinary_util_BasicArrayListD;

class GeographicMapEventHandler : org_allbinary_logic_util_event_handler_BasicEventHandler.BasicEventHandler
{
    alias AllBinaryGameLayer = org_allbinary_game_layer_AllBinaryGameLayer.AllBinaryGameLayer;
    alias EventListenerInterface = org_allbinary_logic_util_event_EventListenerInterface.EventListenerInterface;
    alias BasicEventHandler = org_allbinary_logic_util_event_handler_BasicEventHandler.BasicEventHandler;
    alias EventStrings = org_allbinary_logic_util_event_EventStrings.EventStrings;
    alias BasicArrayList = org_allbinary_util_BasicArrayList.BasicArrayList;
    alias BasicArrayListD = org_allbinary_util_BasicArrayListD.BasicArrayListD;
    private BasicArrayList list;
    private static __gshared GeographicMapEventHandler jcell_instance;
    private static ref GeographicMapEventHandler instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new GeographicMapEventHandler();
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_GeographicMapEventHandler()
{
    this.list = new BasicArrayListD();
}
    static if (__traits(hasMember, org_allbinary_logic_util_event_handler_BasicEventHandler.BasicEventHandler, "removeAllListeners") && __traits(getOverloads, org_allbinary_logic_util_event_handler_BasicEventHandler.BasicEventHandler, "removeAllListeners").length > 0) alias removeAllListeners = org_allbinary_logic_util_event_handler_BasicEventHandler.BasicEventHandler.removeAllListeners;
    static if (__traits(hasMember, org_allbinary_logic_util_event_handler_BasicEventHandler.BasicEventHandler, "removeListener") && __traits(getOverloads, org_allbinary_logic_util_event_handler_BasicEventHandler.BasicEventHandler, "removeListener").length > 0) alias removeListener = org_allbinary_logic_util_event_handler_BasicEventHandler.BasicEventHandler.removeListener;
    static if (__traits(hasMember, org_allbinary_logic_util_event_handler_BasicEventHandler.BasicEventHandler, "fireEvent") && __traits(getOverloads, org_allbinary_logic_util_event_handler_BasicEventHandler.BasicEventHandler, "fireEvent").length > 0) alias fireEvent = org_allbinary_logic_util_event_handler_BasicEventHandler.BasicEventHandler.fireEvent;
    

    static GeographicMapEventHandler getInstance()
    {
        return GeographicMapEventHandler.instance;
    }
    

    this()
    {
        this.jfields_GeographicMapEventHandler();
    }
    

    void addListener(AllBinaryGameLayer gameLayer)
    {
        if (!this.list.contains(gameLayer)) {
            this.list.add(gameLayer);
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
    

    void fireEvent()
    {
        for (int index = this.list.size(); --index >= 0; ) {
            try {
                AllBinaryGameLayer gameLayer = jcast!(AllBinaryGameLayer)(this.list.get(index));
                gameLayer.move();
            } catch (JException e) {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, EventStrings.getInstance().FIRE_EVENT, e);
            }
        }
    }
}

