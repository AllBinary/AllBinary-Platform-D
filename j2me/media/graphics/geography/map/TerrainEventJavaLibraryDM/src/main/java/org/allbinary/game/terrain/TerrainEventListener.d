// Generated Code Do Not Modify
module org_allbinary_game_terrain_TerrainEventListener;

import jall;
static import org_allbinary_logic_communication_log_ForcedLogUtil;
static import org_allbinary_logic_util_event_AllBinaryEventObject;
static import org_allbinary_logic_util_event_EventStrings;
static import org_allbinary_util_BasicArrayList;
static import org_allbinary_util_BasicArrayListD;
static import org_allbinary_game_terrain_TerrainEventListenerInterface;
static import org_allbinary_game_terrain_TerrainEvent;

class TerrainEventListener : JObjectBase, org_allbinary_game_terrain_TerrainEventListenerInterface.TerrainEventListenerInterface
{
    alias ForcedLogUtil = org_allbinary_logic_communication_log_ForcedLogUtil.ForcedLogUtil;
    alias AllBinaryEventObject = org_allbinary_logic_util_event_AllBinaryEventObject.AllBinaryEventObject;
    alias EventStrings = org_allbinary_logic_util_event_EventStrings.EventStrings;
    alias BasicArrayList = org_allbinary_util_BasicArrayList.BasicArrayList;
    alias BasicArrayListD = org_allbinary_util_BasicArrayListD.BasicArrayListD;
    alias TerrainEventListenerInterface = org_allbinary_game_terrain_TerrainEventListenerInterface.TerrainEventListenerInterface;
    alias TerrainEvent = org_allbinary_game_terrain_TerrainEvent.TerrainEvent;
    private BasicArrayList list;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_TerrainEventListener()
{
    this.list = new BasicArrayListD();
}

this()
{
    this.jfields_TerrainEventListener();
}
    

    void onEvent(AllBinaryEventObject eventObject)
    {
        ForcedLogUtil.log(EventStrings.getInstance().PERFORMANCE_MESSAGE, this);
    }
    

    void onTerrainEvent(TerrainEvent terrainEvent)
    {
        this.list.clear();
        this.list.add(terrainEvent);
    }
    

    BasicArrayList getList()
    {
        return this.list;
    }
}

