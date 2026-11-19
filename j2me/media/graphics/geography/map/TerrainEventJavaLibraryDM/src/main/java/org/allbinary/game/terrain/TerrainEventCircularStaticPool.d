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
module org_allbinary_game_terrain_TerrainEventCircularStaticPool;

import jall;
static import org_allbinary_logic_util_event_AllBinaryEventCircularPool;
static import org_allbinary_game_terrain_TerrainEventFactory;
static import org_allbinary_game_terrain_TerrainEvent;
static import org_allbinary_game_terrain_BasicTerrainInfo;

class TerrainEventCircularStaticPool : JObjectBase
{
    alias AllBinaryEventCircularPool = org_allbinary_logic_util_event_AllBinaryEventCircularPool.AllBinaryEventCircularPool;
    alias TerrainEventFactory = org_allbinary_game_terrain_TerrainEventFactory.TerrainEventFactory;
    alias TerrainEvent = org_allbinary_game_terrain_TerrainEvent.TerrainEvent;
    alias BasicTerrainInfo = org_allbinary_game_terrain_BasicTerrainInfo.BasicTerrainInfo;
    private AllBinaryEventCircularPool EVENT_POOL;
    private static __gshared TerrainEventCircularStaticPool jcell_instance;
    private static ref TerrainEventCircularStaticPool instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new TerrainEventCircularStaticPool();
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_TerrainEventCircularStaticPool()
{
    this.EVENT_POOL = new AllBinaryEventCircularPool(20);
}

this()
{
    this.jfields_TerrainEventCircularStaticPool();
}
    

    static TerrainEventCircularStaticPool getInstance()
    {
        return TerrainEventCircularStaticPool.instance;
    }
    

    void init_()
    {
        this.EVENT_POOL.initAllBinaryEventCircularPool(new TerrainEventFactory());
    }
    

    TerrainEvent getNext(BasicTerrainInfo basicTerrainInfo)
    {
        TerrainEvent trackingEvent = jcast!(TerrainEvent)(this.EVENT_POOL.getNextInstance());
        trackingEvent.setBasicTerrainInfoForCircularStaticPool(basicTerrainInfo);
        return trackingEvent;
    }
}

