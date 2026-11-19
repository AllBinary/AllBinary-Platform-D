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
module org_allbinary_game_ag_ai_NullAIFactory;

import jall;
static import org_allbinary_ai_ArtificialIntelligenceInterface;
static import org_allbinary_game_ai_ArtificialIntelligenceInterfaceFactoryInterface;
static import org_allbinary_game_input_GameInput;
static import org_allbinary_layer_AllBinaryLayer;
static import org_allbinary_util_ABHashtable;
static import org_allbinary_game_ag_ai_NullAI;

class NullAIFactory : JObjectBase, org_allbinary_game_ai_ArtificialIntelligenceInterfaceFactoryInterface.ArtificialIntelligenceInterfaceFactoryInterface
{
    alias ArtificialIntelligenceInterface = org_allbinary_ai_ArtificialIntelligenceInterface.ArtificialIntelligenceInterface;
    alias ArtificialIntelligenceInterfaceFactoryInterface = org_allbinary_game_ai_ArtificialIntelligenceInterfaceFactoryInterface.ArtificialIntelligenceInterfaceFactoryInterface;
    alias GameInput = org_allbinary_game_input_GameInput.GameInput;
    alias AllBinaryLayer = org_allbinary_layer_AllBinaryLayer.AllBinaryLayer;
    alias ABHashtable = org_allbinary_util_ABHashtable.ABHashtable;
    alias NullAI = org_allbinary_game_ag_ai_NullAI.NullAI;
    private static __gshared NullAI jcell_NULL_AI;
    private static ref NullAI NULL_AI() { jclinit(); return jcell_NULL_AI; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_NULL_AI = new NullAI();
}
    

    ArtificialIntelligenceInterface getInstance(ABHashtable hashtable, AllBinaryLayer ownerLayerInterface, GameInput gameInput)
    {
        return NullAIFactory.NULL_AI;
    }
    

    static ArtificialIntelligenceInterface getInstance_jstatic()
    {
        return NullAIFactory.NULL_AI;
    }
}

