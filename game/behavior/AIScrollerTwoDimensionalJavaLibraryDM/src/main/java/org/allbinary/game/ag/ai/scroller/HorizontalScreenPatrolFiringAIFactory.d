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
module org_allbinary_game_ag_ai_scroller_HorizontalScreenPatrolFiringAIFactory;

import jall;
static import org_allbinary_ai_ArtificialIntelligenceInterface;
static import org_allbinary_game_ai_ArtificialIntelligenceInterfaceFactoryInterface;
static import org_allbinary_game_input_GameInput;
static import org_allbinary_layer_AllBinaryLayer;
static import org_allbinary_util_ABHashtable;
static import org_allbinary_game_ag_ai_scroller_HorizontalScreenPatrolAI;

class HorizontalScreenPatrolFiringAIFactory : JObjectBase, org_allbinary_game_ai_ArtificialIntelligenceInterfaceFactoryInterface.ArtificialIntelligenceInterfaceFactoryInterface
{
    alias ArtificialIntelligenceInterface = org_allbinary_ai_ArtificialIntelligenceInterface.ArtificialIntelligenceInterface;
    alias ArtificialIntelligenceInterfaceFactoryInterface = org_allbinary_game_ai_ArtificialIntelligenceInterfaceFactoryInterface.ArtificialIntelligenceInterfaceFactoryInterface;
    alias GameInput = org_allbinary_game_input_GameInput.GameInput;
    alias AllBinaryLayer = org_allbinary_layer_AllBinaryLayer.AllBinaryLayer;
    alias ABHashtable = org_allbinary_util_ABHashtable.ABHashtable;
    alias HorizontalScreenPatrolAI = org_allbinary_game_ag_ai_scroller_HorizontalScreenPatrolAI.HorizontalScreenPatrolAI;
    

    ArtificialIntelligenceInterface getInstance(ABHashtable hashtable, AllBinaryLayer ownerLayerInterface, GameInput gameInput)
    {
        return new HorizontalScreenPatrolAI(hashtable, ownerLayerInterface, gameInput);
    }
}

