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
module org_allbinary_game_part_PartFactoryInterface;

import jall;
static import org_allbinary_graphics_RelativeRelationship;
static import org_allbinary_layer_AllBinaryLayer;
static import org_allbinary_game_part_PartInterface;

interface PartFactoryInterface : JObject
{
    alias RelativeRelationship = org_allbinary_graphics_RelativeRelationship.RelativeRelationship;
    alias AllBinaryLayer = org_allbinary_layer_AllBinaryLayer.AllBinaryLayer;
    alias PartInterface = org_allbinary_game_part_PartInterface.PartInterface;
    PartInterface getInstance(AllBinaryLayer sourceLayerInterface, RelativeRelationship relativeRelationship);
}

