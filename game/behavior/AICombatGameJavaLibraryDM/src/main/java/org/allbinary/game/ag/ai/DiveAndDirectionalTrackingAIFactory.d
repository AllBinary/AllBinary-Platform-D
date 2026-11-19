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
module org_allbinary_game_ag_ai_DiveAndDirectionalTrackingAIFactory;

import jall;
static import org_allbinary_ai_ArtificialIntelligenceInterface;
static import org_allbinary_game_ag_ai_tactical_BasicRandomAIFactory;
static import org_allbinary_game_ai_ArtificialIntelligenceInterfaceFactoryInterface;
static import org_allbinary_game_ai_BasicAI;
static import org_allbinary_game_input_GameInput;
static import org_allbinary_layer_AllBinaryLayer;
static import org_allbinary_logic_util_visitor_Visitor;
static import org_allbinary_util_ABHashtable;
static import org_allbinary_game_ag_ai_ThrustAIVisitorFactory;
static import org_allbinary_game_ag_ai_BasicProbabilityAIDataFactory;
static import org_allbinary_game_ag_ai_LastKeyAIVisitorFactory;
static import org_allbinary_game_ag_ai_DiveAndDirectionalTrackingAI;

class DiveAndDirectionalTrackingAIFactory : JObjectBase, org_allbinary_game_ai_ArtificialIntelligenceInterfaceFactoryInterface.ArtificialIntelligenceInterfaceFactoryInterface
{
    alias ArtificialIntelligenceInterface = org_allbinary_ai_ArtificialIntelligenceInterface.ArtificialIntelligenceInterface;
    alias BasicRandomAIFactory = org_allbinary_game_ag_ai_tactical_BasicRandomAIFactory.BasicRandomAIFactory;
    alias ArtificialIntelligenceInterfaceFactoryInterface = org_allbinary_game_ai_ArtificialIntelligenceInterfaceFactoryInterface.ArtificialIntelligenceInterfaceFactoryInterface;
    alias BasicAI = org_allbinary_game_ai_BasicAI.BasicAI;
    alias GameInput = org_allbinary_game_input_GameInput.GameInput;
    alias AllBinaryLayer = org_allbinary_layer_AllBinaryLayer.AllBinaryLayer;
    alias Visitor = org_allbinary_logic_util_visitor_Visitor.Visitor;
    alias ABHashtable = org_allbinary_util_ABHashtable.ABHashtable;
    alias ThrustAIVisitorFactory = org_allbinary_game_ag_ai_ThrustAIVisitorFactory.ThrustAIVisitorFactory;
    alias BasicProbabilityAIDataFactory = org_allbinary_game_ag_ai_BasicProbabilityAIDataFactory.BasicProbabilityAIDataFactory;
    alias LastKeyAIVisitorFactory = org_allbinary_game_ag_ai_LastKeyAIVisitorFactory.LastKeyAIVisitorFactory;
    alias DiveAndDirectionalTrackingAI = org_allbinary_game_ag_ai_DiveAndDirectionalTrackingAI.DiveAndDirectionalTrackingAI;
    

    ArtificialIntelligenceInterface getInstance(ABHashtable hashtable, AllBinaryLayer ownerLayerInterface, GameInput gameInput)
    {
        JObject visitorCanBeNull = hashtable.get(BasicAI.AI_VISITOR);
        if (visitorCanBeNull is null) {
            visitorCanBeNull = ThrustAIVisitorFactory.getInstance();
        }
        ABHashtable hashtable2 = new BasicProbabilityAIDataFactory().getInstance();
        hashtable2.put(BasicAI.AI_VISITOR, LastKeyAIVisitorFactory.getInstance());
        ArtificialIntelligenceInterface artificialIntelligenceInterface = new BasicRandomAIFactory().getInstance(hashtable2, ownerLayerInterface, gameInput);
        return new DiveAndDirectionalTrackingAI(ownerLayerInterface, artificialIntelligenceInterface, gameInput, jcast!(Visitor)(visitorCanBeNull));
    }
}

