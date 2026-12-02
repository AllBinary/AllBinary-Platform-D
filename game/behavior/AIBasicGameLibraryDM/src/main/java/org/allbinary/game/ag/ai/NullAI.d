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
module org_allbinary_game_ag_ai_NullAI;

import jall;
static import org_allbinary_ai_ArtificialIntelligence;
static import org_allbinary_layer_AllBinaryLayerManager;

class NullAI : org_allbinary_ai_ArtificialIntelligence.ArtificialIntelligence
{
    alias ArtificialIntelligence = org_allbinary_ai_ArtificialIntelligence.ArtificialIntelligence;
    alias AllBinaryLayerManager = org_allbinary_layer_AllBinaryLayerManager.AllBinaryLayerManager;
    static if (__traits(hasMember, org_allbinary_ai_ArtificialIntelligence.ArtificialIntelligence, "processAI") && __traits(getOverloads, org_allbinary_ai_ArtificialIntelligence.ArtificialIntelligence, "processAI").length > 0) alias processAI = org_allbinary_ai_ArtificialIntelligence.ArtificialIntelligence.processAI;
    

    this()
    {
    }
    

    override void processAI(AllBinaryLayerManager allBinaryLayerManager)
    {
    }
}

