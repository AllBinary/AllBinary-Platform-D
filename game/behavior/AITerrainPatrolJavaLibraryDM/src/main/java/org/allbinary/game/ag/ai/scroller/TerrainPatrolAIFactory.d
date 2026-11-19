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
module org_allbinary_game_ag_ai_scroller_TerrainPatrolAIFactory;

import jall;
static import org_allbinary_ai_ArtificialIntelligenceInterface;
static import org_allbinary_game_ai_ArtificialIntelligenceInterfaceFactoryInterface;
static import org_allbinary_game_input_GameInput;
static import org_allbinary_layer_AllBinaryLayer;
static import org_allbinary_logic_math_SmallIntegerSingletonFactory;
static import org_allbinary_util_ABHashtable;
static import org_allbinary_game_ag_ai_scroller_BasePatrolAI;
static import org_allbinary_game_ag_ai_scroller_TerrainPatrolAI;

class TerrainPatrolAIFactory : JObjectBase, org_allbinary_game_ai_ArtificialIntelligenceInterfaceFactoryInterface.ArtificialIntelligenceInterfaceFactoryInterface
{
    alias ArtificialIntelligenceInterface = org_allbinary_ai_ArtificialIntelligenceInterface.ArtificialIntelligenceInterface;
    alias ArtificialIntelligenceInterfaceFactoryInterface = org_allbinary_game_ai_ArtificialIntelligenceInterfaceFactoryInterface.ArtificialIntelligenceInterfaceFactoryInterface;
    alias GameInput = org_allbinary_game_input_GameInput.GameInput;
    alias AllBinaryLayer = org_allbinary_layer_AllBinaryLayer.AllBinaryLayer;
    alias SmallIntegerSingletonFactory = org_allbinary_logic_math_SmallIntegerSingletonFactory.SmallIntegerSingletonFactory;
    alias ABHashtable = org_allbinary_util_ABHashtable.ABHashtable;
    alias BasePatrolAI = org_allbinary_game_ag_ai_scroller_BasePatrolAI.BasePatrolAI;
    alias TerrainPatrolAI = org_allbinary_game_ag_ai_scroller_TerrainPatrolAI.TerrainPatrolAI;
    

    ArtificialIntelligenceInterface getInstance(ABHashtable hashtable, AllBinaryLayer ownerLayerInterface, GameInput gameInput)
    {
        hashtable.put(BasePatrolAI.MAX_DISTANCE, SmallIntegerSingletonFactory.getInstance().getAt(220));
        return new TerrainPatrolAI(hashtable, ownerLayerInterface, gameInput);
    }
}

