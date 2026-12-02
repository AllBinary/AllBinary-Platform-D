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
module org_allbinary_game_ag_ai_NumberOnOwnGroupSequenceAI;

import jall;
static import org_allbinary_ai_ArtificialIntelligenceInterface;
static import org_allbinary_game_ag_ai_sequence_SequenceAI;
static import org_allbinary_game_input_GameInput;
static import org_allbinary_game_layer_identification_GroupLayerManagerListener;
static import org_allbinary_layer_AllBinaryLayer;
static import org_allbinary_layer_AllBinaryLayerManager;

class NumberOnOwnGroupSequenceAI : org_allbinary_game_ag_ai_sequence_SequenceAI.SequenceAI
{
    alias ArtificialIntelligenceInterface = org_allbinary_ai_ArtificialIntelligenceInterface.ArtificialIntelligenceInterface;
    alias SequenceAI = org_allbinary_game_ag_ai_sequence_SequenceAI.SequenceAI;
    alias GameInput = org_allbinary_game_input_GameInput.GameInput;
    alias GroupLayerManagerListener = org_allbinary_game_layer_identification_GroupLayerManagerListener.GroupLayerManagerListener;
    alias AllBinaryLayer = org_allbinary_layer_AllBinaryLayer.AllBinaryLayer;
    alias AllBinaryLayerManager = org_allbinary_layer_AllBinaryLayerManager.AllBinaryLayerManager;
    private Integer[] numberOnSameTeam;
    static if (__traits(hasMember, org_allbinary_game_ag_ai_sequence_SequenceAI.SequenceAI, "processAI") && __traits(getOverloads, org_allbinary_game_ag_ai_sequence_SequenceAI.SequenceAI, "processAI").length > 0) alias processAI = org_allbinary_game_ag_ai_sequence_SequenceAI.SequenceAI.processAI;
    

    this(Integer[] numberOnSameTeam, ArtificialIntelligenceInterface[] artificialIntelligenceInterface, AllBinaryLayer ownerLayerInterface, GameInput gameInput)
    {
        super(artificialIntelligenceInterface, ownerLayerInterface, gameInput);
        this.numberOnSameTeam = numberOnSameTeam;
    }
    

    override void processAI(AllBinaryLayerManager allBinaryLayerManager)
    {
        AllBinaryLayer layerInterface = this.getOwnerLayerInterface();
        int index = this.getIndex();
        if (cast(int) this.numberOnSameTeam.length > index) {
            int size = GroupLayerManagerListener.getInstance().getGroupSizeFromInterface(layerInterface);
            if (this.numberOnSameTeam[index].intValue() > size) {
                this.next();
            }
        }
        super.processAI(allBinaryLayerManager);
    }
}

