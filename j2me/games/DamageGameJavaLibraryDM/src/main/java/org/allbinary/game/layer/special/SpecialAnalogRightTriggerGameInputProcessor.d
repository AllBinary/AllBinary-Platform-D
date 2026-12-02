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
module org_allbinary_game_layer_special_SpecialAnalogRightTriggerGameInputProcessor;

import jall;
static import org_allbinary_game_input_event_GameKeyEvent;
static import org_allbinary_layer_AllBinaryLayerManager;
static import org_allbinary_game_layer_special_SpecialGameInputProcessor;
static import org_allbinary_game_layer_special_CollidableDestroyableDamageableLayer;

class SpecialAnalogRightTriggerGameInputProcessor : org_allbinary_game_layer_special_SpecialGameInputProcessor.SpecialGameInputProcessor
{
    alias GameKeyEvent = org_allbinary_game_input_event_GameKeyEvent.GameKeyEvent;
    alias AllBinaryLayerManager = org_allbinary_layer_AllBinaryLayerManager.AllBinaryLayerManager;
    alias SpecialGameInputProcessor = org_allbinary_game_layer_special_SpecialGameInputProcessor.SpecialGameInputProcessor;
    alias CollidableDestroyableDamageableLayer = org_allbinary_game_layer_special_CollidableDestroyableDamageableLayer.CollidableDestroyableDamageableLayer;
    static if (__traits(hasMember, org_allbinary_game_layer_special_SpecialGameInputProcessor.SpecialGameInputProcessor, "processAnalog") && __traits(getOverloads, org_allbinary_game_layer_special_SpecialGameInputProcessor.SpecialGameInputProcessor, "processAnalog").length > 0) alias processAnalog = org_allbinary_game_layer_special_SpecialGameInputProcessor.SpecialGameInputProcessor.processAnalog;
    

    this(CollidableDestroyableDamageableLayer collidableDestroyableDamageableLayer)
    {
        super(collidableDestroyableDamageableLayer);
    }
    

    override void processAnalog(AllBinaryLayerManager allbinaryLayerManager, GameKeyEvent gameKeyEvent, int yAnalogValue)
    {
        this.collidableDestroyableDamageableLayer.rightTrigger(allbinaryLayerManager, gameKeyEvent, yAnalogValue);
    }
}

