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
module org_allbinary_game_ag_ai_tactical_BasicRandomAIFactory;

import jall;
static import org_allbinary_ai_ArtificialIntelligenceInterface;
static import org_allbinary_game_ai_ArtificialIntelligenceInterfaceFactoryInterface;
static import org_allbinary_game_ai_BasicAI;
static import org_allbinary_game_ag_ai_InputProbability;
static import org_allbinary_game_input_GameInput;
static import org_allbinary_layer_AllBinaryLayer;
static import org_allbinary_logic_util_visitor_Visitor;
static import org_allbinary_util_ABHashtable;
static import org_allbinary_game_ag_ai_tactical_BasicRandomAI;

class BasicRandomAIFactory : JObjectBase, org_allbinary_game_ai_ArtificialIntelligenceInterfaceFactoryInterface.ArtificialIntelligenceInterfaceFactoryInterface
{
    alias ArtificialIntelligenceInterface = org_allbinary_ai_ArtificialIntelligenceInterface.ArtificialIntelligenceInterface;
    alias ArtificialIntelligenceInterfaceFactoryInterface = org_allbinary_game_ai_ArtificialIntelligenceInterfaceFactoryInterface.ArtificialIntelligenceInterfaceFactoryInterface;
    alias BasicAI = org_allbinary_game_ai_BasicAI.BasicAI;
    alias InputProbability = org_allbinary_game_ag_ai_InputProbability.InputProbability;
    alias GameInput = org_allbinary_game_input_GameInput.GameInput;
    alias AllBinaryLayer = org_allbinary_layer_AllBinaryLayer.AllBinaryLayer;
    alias Visitor = org_allbinary_logic_util_visitor_Visitor.Visitor;
    alias ABHashtable = org_allbinary_util_ABHashtable.ABHashtable;
    alias BasicRandomAI = org_allbinary_game_ag_ai_tactical_BasicRandomAI.BasicRandomAI;
    

    ArtificialIntelligenceInterface getInstance(ABHashtable hashtable, AllBinaryLayer ownerLayerInterface, GameInput gameInput)
    {
        Visitor visitor = jcast!(Visitor)(hashtable.get(BasicAI.AI_VISITOR));
        if (visitor is null) {
            throw jthrowable(new JException("No Visitor Provided"));
        }
        InputProbability inputProbability = jcast!(InputProbability)(hashtable.get(InputProbability.INPUT_PROBABILITY));
        return new BasicRandomAI(ownerLayerInterface, gameInput, inputProbability, visitor);
    }
}

