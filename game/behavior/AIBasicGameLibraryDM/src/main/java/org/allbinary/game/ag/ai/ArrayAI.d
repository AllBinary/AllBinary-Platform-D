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
module org_allbinary_game_ag_ai_ArrayAI;

import jall;
static import org_allbinary_ai_ArtificialIntelligenceInterface;
static import org_allbinary_game_input_GameInput;
static import org_allbinary_layer_AllBinaryLayer;
static import org_allbinary_layer_AllBinaryLayerManager;
static import org_allbinary_game_ai_BasicAI;

class ArrayAI : org_allbinary_game_ai_BasicAI.BasicAI
{
    alias ArtificialIntelligenceInterface = org_allbinary_ai_ArtificialIntelligenceInterface.ArtificialIntelligenceInterface;
    alias GameInput = org_allbinary_game_input_GameInput.GameInput;
    alias AllBinaryLayer = org_allbinary_layer_AllBinaryLayer.AllBinaryLayer;
    alias AllBinaryLayerManager = org_allbinary_layer_AllBinaryLayerManager.AllBinaryLayerManager;
    alias BasicAI = org_allbinary_game_ai_BasicAI.BasicAI;
    private ArtificialIntelligenceInterface[] artificialIntelligenceInterfaceArray;
    static if (__traits(hasMember, org_allbinary_game_ai_BasicAI.BasicAI, "processAI") && __traits(getOverloads, org_allbinary_game_ai_BasicAI.BasicAI, "processAI").length > 0) alias processAI = org_allbinary_game_ai_BasicAI.BasicAI.processAI;
    

    this(ArtificialIntelligenceInterface[] artificialIntelligenceInterface, AllBinaryLayer ownerLayerInterface, GameInput gameInput)
    {
        super(ownerLayerInterface, gameInput);
        this.artificialIntelligenceInterfaceArray = artificialIntelligenceInterface;
    }
    

    override void processAI(AllBinaryLayerManager allBinaryLayerManager)
    {
        int size = cast(int) this.artificialIntelligenceInterfaceArray.length;
        for (int index = 0; index < size; index++) {
            this.artificialIntelligenceInterfaceArray[index].processAI(allBinaryLayerManager);
        }
    }
    

    ArtificialIntelligenceInterface[] getArtificialIntelligenceInterface()
    {
        return this.artificialIntelligenceInterfaceArray;
    }
}

