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
module org_allbinary_game_ag_ai_sequence_NumberLayersSequenceAIFactory;

import jall;
static import org_allbinary_ai_ArtificialIntelligenceInterface;
static import org_allbinary_game_input_GameInput;
static import org_allbinary_layer_AllBinaryLayer;
static import org_allbinary_game_ag_ai_sequence_NumberLayersSequenceAI;

class NumberLayersSequenceAIFactory : JObjectBase
{
    alias ArtificialIntelligenceInterface = org_allbinary_ai_ArtificialIntelligenceInterface.ArtificialIntelligenceInterface;
    alias GameInput = org_allbinary_game_input_GameInput.GameInput;
    alias AllBinaryLayer = org_allbinary_layer_AllBinaryLayer.AllBinaryLayer;
    alias NumberLayersSequenceAI = org_allbinary_game_ag_ai_sequence_NumberLayersSequenceAI.NumberLayersSequenceAI;
    

    ArtificialIntelligenceInterface getInstance(int numberOfEnemiesLeft, ArtificialIntelligenceInterface[] artificialIntelligenceInterface, AllBinaryLayer ownerLayerInterface, GameInput gameInput)
    {
        return new NumberLayersSequenceAI(numberOfEnemiesLeft, artificialIntelligenceInterface, ownerLayerInterface, gameInput);
    }
}

