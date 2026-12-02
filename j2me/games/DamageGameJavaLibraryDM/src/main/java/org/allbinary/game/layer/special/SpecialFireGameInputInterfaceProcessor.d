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
module org_allbinary_game_layer_special_SpecialFireGameInputInterfaceProcessor;

import jall;
static import org_allbinary_game_input_event_GameKeyEvent;
static import org_allbinary_layer_AllBinaryLayerManager;
static import org_allbinary_game_layer_special_SpecialGameInputInterfaceProcessor;
static import org_allbinary_game_layer_special_SpecialGameInputInterface;

class SpecialFireGameInputInterfaceProcessor : org_allbinary_game_layer_special_SpecialGameInputInterfaceProcessor.SpecialGameInputInterfaceProcessor
{
    alias GameKeyEvent = org_allbinary_game_input_event_GameKeyEvent.GameKeyEvent;
    alias AllBinaryLayerManager = org_allbinary_layer_AllBinaryLayerManager.AllBinaryLayerManager;
    alias SpecialGameInputInterfaceProcessor = org_allbinary_game_layer_special_SpecialGameInputInterfaceProcessor.SpecialGameInputInterfaceProcessor;
    alias SpecialGameInputInterface = org_allbinary_game_layer_special_SpecialGameInputInterface.SpecialGameInputInterface;
    static if (__traits(hasMember, org_allbinary_game_layer_special_SpecialGameInputInterfaceProcessor.SpecialGameInputInterfaceProcessor, "processEvent") && __traits(getOverloads, org_allbinary_game_layer_special_SpecialGameInputInterfaceProcessor.SpecialGameInputInterfaceProcessor, "processEvent").length > 0) alias processEvent = org_allbinary_game_layer_special_SpecialGameInputInterfaceProcessor.SpecialGameInputInterfaceProcessor.processEvent;
    

    this(SpecialGameInputInterface collidableDestroyableDamageableLayer)
    {
        super(collidableDestroyableDamageableLayer);
    }
    

    override void processEvent(AllBinaryLayerManager allbinaryLayerManager, GameKeyEvent gameKeyEvent)
    {
        this.specialGameInputInterface.fire(allbinaryLayerManager, gameKeyEvent);
    }
}

