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
module org_allbinary_ai_ArtificialIntelligenceInterface;

import jall;
static import org_allbinary_graphics_IdentifierInterface;
static import org_allbinary_layer_AllBinaryLayerManager;

interface ArtificialIntelligenceInterface : JObject, org_allbinary_graphics_IdentifierInterface.IdentifierInterface
{
    alias IdentifierInterface = org_allbinary_graphics_IdentifierInterface.IdentifierInterface;
    alias AllBinaryLayerManager = org_allbinary_layer_AllBinaryLayerManager.AllBinaryLayerManager;
    void processAI(AllBinaryLayerManager layerManager);
}

