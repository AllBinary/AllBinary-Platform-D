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
module org_allbinary_game_ag_ai_sequence_NumberLayersSequenceAI;

import jall;
static import org_allbinary_ai_ArtificialIntelligenceInterface;
static import org_allbinary_game_input_GameInput;
static import org_allbinary_layer_AllBinaryLayer;
static import org_allbinary_layer_AllBinaryLayerManager;
static import org_allbinary_game_ag_ai_sequence_SequenceAI;

class NumberLayersSequenceAI : org_allbinary_game_ag_ai_sequence_SequenceAI.SequenceAI
{
    alias ArtificialIntelligenceInterface = org_allbinary_ai_ArtificialIntelligenceInterface.ArtificialIntelligenceInterface;
    alias GameInput = org_allbinary_game_input_GameInput.GameInput;
    alias AllBinaryLayer = org_allbinary_layer_AllBinaryLayer.AllBinaryLayer;
    alias AllBinaryLayerManager = org_allbinary_layer_AllBinaryLayerManager.AllBinaryLayerManager;
    alias SequenceAI = org_allbinary_game_ag_ai_sequence_SequenceAI.SequenceAI;
    private int numberOfLayersLeft;
    static if (__traits(hasMember, org_allbinary_game_ag_ai_sequence_SequenceAI.SequenceAI, "processAI") && __traits(getOverloads, org_allbinary_game_ag_ai_sequence_SequenceAI.SequenceAI, "processAI").length > 0) alias processAI = org_allbinary_game_ag_ai_sequence_SequenceAI.SequenceAI.processAI;
    

    this(int numberOfEnemiesLeft, ArtificialIntelligenceInterface[] artificialIntelligenceInterface, AllBinaryLayer ownerLayerInterface, GameInput gameInput)
    {
        super(artificialIntelligenceInterface, ownerLayerInterface, gameInput);
        this.numberOfLayersLeft = numberOfEnemiesLeft;
    }
    

    override void processAI(AllBinaryLayerManager allBinaryLayerManager)
    {
        if (this.getIndex() == 0) {
            if (allBinaryLayerManager.getSize() < this.numberOfLayersLeft) {
                this.setIndex(1);
            }
        }
        super.processAI(allBinaryLayerManager);
    }
}

