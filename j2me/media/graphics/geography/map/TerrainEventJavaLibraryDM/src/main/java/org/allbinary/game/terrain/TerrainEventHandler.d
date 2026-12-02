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
module org_allbinary_game_terrain_TerrainEventHandler;

import jall;
static import org_allbinary_logic_StdUtil;
static import org_allbinary_logic_util_event_AllBinaryEventObject;
static import org_allbinary_logic_util_event_EventListenerInterface;
static import org_allbinary_logic_util_event_EventStrings;
static import org_allbinary_logic_util_event_handler_BasicEventHandler;
static import org_allbinary_util_ABHashtable;
static import org_allbinary_util_BasicArrayList;
static import org_allbinary_util_BasicArrayListD;
static import org_allbinary_game_terrain_TerrainEventListener;
static import org_allbinary_game_terrain_TerrainEvent;
static import org_allbinary_game_terrain_TerrainEventListenerInterface;

class TerrainEventHandler : org_allbinary_logic_util_event_handler_BasicEventHandler.BasicEventHandler
{
    alias StdUtil = org_allbinary_logic_StdUtil.StdUtil;
    alias AllBinaryEventObject = org_allbinary_logic_util_event_AllBinaryEventObject.AllBinaryEventObject;
    alias EventListenerInterface = org_allbinary_logic_util_event_EventListenerInterface.EventListenerInterface;
    alias EventStrings = org_allbinary_logic_util_event_EventStrings.EventStrings;
    alias BasicEventHandler = org_allbinary_logic_util_event_handler_BasicEventHandler.BasicEventHandler;
    alias ABHashtable = org_allbinary_util_ABHashtable.ABHashtable;
    alias BasicArrayList = org_allbinary_util_BasicArrayList.BasicArrayList;
    alias BasicArrayListD = org_allbinary_util_BasicArrayListD.BasicArrayListD;
    alias TerrainEventListener = org_allbinary_game_terrain_TerrainEventListener.TerrainEventListener;
    alias TerrainEvent = org_allbinary_game_terrain_TerrainEvent.TerrainEvent;
    alias TerrainEventListenerInterface = org_allbinary_game_terrain_TerrainEventListenerInterface.TerrainEventListenerInterface;
    private BasicArrayList list;
    private static __gshared ABHashtable jcell_hashtable;
    private static ref ABHashtable hashtable() { jclinit(); return jcell_hashtable; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_hashtable = StdUtil.getInstance().NULL_TABLE;
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_TerrainEventHandler()
{
    this.list = new BasicArrayListD();
}
    static if (__traits(hasMember, org_allbinary_logic_util_event_handler_BasicEventHandler.BasicEventHandler, "removeAllListeners") && __traits(getOverloads, org_allbinary_logic_util_event_handler_BasicEventHandler.BasicEventHandler, "removeAllListeners").length > 0) alias removeAllListeners = org_allbinary_logic_util_event_handler_BasicEventHandler.BasicEventHandler.removeAllListeners;
    static if (__traits(hasMember, org_allbinary_logic_util_event_handler_BasicEventHandler.BasicEventHandler, "removeListener") && __traits(getOverloads, org_allbinary_logic_util_event_handler_BasicEventHandler.BasicEventHandler, "removeListener").length > 0) alias removeListener = org_allbinary_logic_util_event_handler_BasicEventHandler.BasicEventHandler.removeListener;
    static if (__traits(hasMember, org_allbinary_logic_util_event_handler_BasicEventHandler.BasicEventHandler, "fireEvent") && __traits(getOverloads, org_allbinary_logic_util_event_handler_BasicEventHandler.BasicEventHandler, "fireEvent").length > 0) alias fireEvent = org_allbinary_logic_util_event_handler_BasicEventHandler.BasicEventHandler.fireEvent;
    static if (__traits(hasMember, org_allbinary_logic_util_event_handler_BasicEventHandler.BasicEventHandler, "process") && __traits(getOverloads, org_allbinary_logic_util_event_handler_BasicEventHandler.BasicEventHandler, "process").length > 0) alias process = org_allbinary_logic_util_event_handler_BasicEventHandler.BasicEventHandler.process;
    

    static void init_()
    {
        TerrainEventHandler.hashtable = StdUtil.getInstance().createHashtable();
    }
    

    static TerrainEventHandler getInstance(JObject anyType)
    {
        JObject eventHandlerCanBeNull = TerrainEventHandler.hashtable.get(anyType);
        if (eventHandlerCanBeNull is null) {
            eventHandlerCanBeNull = new TerrainEventHandler();
            TerrainEventHandler.hashtable.put(anyType, eventHandlerCanBeNull);
        }
        return jcast!(TerrainEventHandler)(eventHandlerCanBeNull);
    }
    

    this()
    {
        this.jfields_TerrainEventHandler();
    }
    

    void addListener(TerrainEventListener terrainEventListener)
    {
        if (!this.list.contains(terrainEventListener)) {
            this.list.add(terrainEventListener);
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
                TerrainEventListener terrainEventListener = jcast!(TerrainEventListener)(this.list.get(index));
                terrainEventListener.onTerrainEvent(jcast!(TerrainEvent)(eventObject));
            } catch (JException e) {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, EventStrings.getInstance().FIRE_EVENT, e);
            }
        }
        super.fireEvent(eventObject);
    }
    

    override void process(AllBinaryEventObject eventObject, EventListenerInterface eventListenerInterface)
    {
        TerrainEventListenerInterface terrainEventListenerInterface = jcast!(TerrainEventListenerInterface)(eventListenerInterface);
        terrainEventListenerInterface.onTerrainEvent(jcast!(TerrainEvent)(eventObject));
    }
}

