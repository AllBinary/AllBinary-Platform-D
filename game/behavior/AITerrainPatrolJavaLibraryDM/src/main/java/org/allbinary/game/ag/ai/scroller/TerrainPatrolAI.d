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
module org_allbinary_game_ag_ai_scroller_TerrainPatrolAI;

import jall;
static import org_allbinary_game_input_GameInput;
static import org_allbinary_game_terrain_BasicTerrainInfo;
static import org_allbinary_game_terrain_TerrainEvent;
static import org_allbinary_game_terrain_TerrainEventCircularStaticPool;
static import org_allbinary_game_terrain_TerrainEventHandler;
static import org_allbinary_game_terrain_TerrainEventListener;
static import org_allbinary_layer_AllBinaryLayer;
static import org_allbinary_math_Angle;
static import org_allbinary_math_AngleFactory;
static import org_allbinary_util_ABHashtable;
static import org_allbinary_util_BasicArrayList;
static import org_allbinary_game_ag_ai_scroller_PacePatrolAI;

class TerrainPatrolAI : org_allbinary_game_ag_ai_scroller_PacePatrolAI.PacePatrolAI
{
    alias GameInput = org_allbinary_game_input_GameInput.GameInput;
    alias BasicTerrainInfo = org_allbinary_game_terrain_BasicTerrainInfo.BasicTerrainInfo;
    alias TerrainEvent = org_allbinary_game_terrain_TerrainEvent.TerrainEvent;
    alias TerrainEventCircularStaticPool = org_allbinary_game_terrain_TerrainEventCircularStaticPool.TerrainEventCircularStaticPool;
    alias TerrainEventHandler = org_allbinary_game_terrain_TerrainEventHandler.TerrainEventHandler;
    alias TerrainEventListener = org_allbinary_game_terrain_TerrainEventListener.TerrainEventListener;
    alias AllBinaryLayer = org_allbinary_layer_AllBinaryLayer.AllBinaryLayer;
    alias Angle = org_allbinary_math_Angle.Angle;
    alias AngleFactory = org_allbinary_math_AngleFactory.AngleFactory;
    alias ABHashtable = org_allbinary_util_ABHashtable.ABHashtable;
    alias BasicArrayList = org_allbinary_util_BasicArrayList.BasicArrayList;
    alias PacePatrolAI = org_allbinary_game_ag_ai_scroller_PacePatrolAI.PacePatrolAI;
    private TerrainEventListener terrainEventListener;
    private Angle DOWN;
    private BasicTerrainInfo CLIFF;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_TerrainPatrolAI()
{
    this.terrainEventListener = new TerrainEventListener();
    this.DOWN = AngleFactory.getInstance().DOWN;
    this.CLIFF = new BasicTerrainInfo(this.DOWN);
}
    static if (__traits(hasMember, org_allbinary_game_ag_ai_scroller_PacePatrolAI.PacePatrolAI, "update") && __traits(getOverloads, org_allbinary_game_ag_ai_scroller_PacePatrolAI.PacePatrolAI, "update").length > 0) alias update = org_allbinary_game_ag_ai_scroller_PacePatrolAI.PacePatrolAI.update;
    

    this(ABHashtable hashtable, AllBinaryLayer ownerLayerInterface, GameInput gameInput)
    {
        super(hashtable, ownerLayerInterface, gameInput);
        this.jfields_TerrainPatrolAI();
        TerrainEventHandler.getInstance(ownerLayerInterface).addListener(this.terrainEventListener);
        this.terrainEventListener.onTerrainEvent(TerrainEventCircularStaticPool.getInstance().getNext(this.CLIFF));
    }
    

    override void update()
    {
        super.update();
        this.changeDirectionIfCliffReached();
    }
    

    private void changeDirectionIfCliffReached()
    {
        BasicArrayList list = this.terrainEventListener.getList();
        int size = list.size();
        for (int index = 0; index < size; index++) {
            TerrainEvent terrainEvent = jcast!(TerrainEvent)(list.removeAt(index));
            BasicTerrainInfo basicTerrainInfo = terrainEvent.getBasicTerrainInfo();
            Angle angle = basicTerrainInfo.getAngle();
            if (angle is this.DOWN) {
                this.nextDirection();
                if (!this.isFollowLimitedByTerrain) {
                    this.logUtil.putF("Following Limited", this, "onTerrainEvent");
                    this.isFollowLimitedByTerrain = true;
                }
            }
        }
    }
}

