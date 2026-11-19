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
module org_allbinary_ai_ArtificialIntelligence;

import jall;
static import org_allbinary_layer_AllBinaryLayerManager;
static import org_allbinary_ai_ArtificialIntelligenceInterface;

class ArtificialIntelligence : JObjectBase, org_allbinary_ai_ArtificialIntelligenceInterface.ArtificialIntelligenceInterface
{
    alias AllBinaryLayerManager = org_allbinary_layer_AllBinaryLayerManager.AllBinaryLayerManager;
    alias ArtificialIntelligenceInterface = org_allbinary_ai_ArtificialIntelligenceInterface.ArtificialIntelligenceInterface;
    enum int AI_ID = 2;
    private static __gshared ArtificialIntelligence jcell_instance;
    private static ref ArtificialIntelligence instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new ArtificialIntelligence();
}
    

    static ArtificialIntelligence getInstance()
    {
        return ArtificialIntelligence.instance;
    }
    

    this()
    {
    }
    

    void processAI(AllBinaryLayerManager layerManager)
    {
    }
    

    int getId()
    {
        return 1;
    }
}

