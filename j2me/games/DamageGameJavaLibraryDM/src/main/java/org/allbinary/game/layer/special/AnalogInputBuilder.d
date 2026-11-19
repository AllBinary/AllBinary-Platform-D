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
module org_allbinary_game_layer_special_AnalogInputBuilder;

import jall;
static import javax_microedition_lcdui_Canvas;
static import org_allbinary_game_input_GameInputProcessor;
static import org_allbinary_game_layer_special_SpecialUpGameInputProcessor;
static import org_allbinary_game_layer_special_SpecialDownGameInputProcessor;
static import org_allbinary_game_layer_special_SpecialRightGameInputProcessor;
static import org_allbinary_game_layer_special_SpecialLeftGameInputProcessor;
static import org_allbinary_game_layer_special_Special1GameInputProcessor;
static import org_allbinary_game_layer_special_Special3GameInputProcessor;
static import org_allbinary_game_layer_special_CollidableDestroyableDamageableLayer;
static import org_allbinary_game_layer_special_SpecialAnalogUpGameInputProcessor;
static import org_allbinary_game_layer_special_SpecialAnalogDownGameInputProcessor;
static import org_allbinary_game_layer_special_SpecialAnalogRightGameInputProcessor;
static import org_allbinary_game_layer_special_SpecialAnalogLeftGameInputProcessor;
static import org_allbinary_game_layer_special_SpecialAnalogLeftTriggerGameInputProcessor;
static import org_allbinary_game_layer_special_SpecialAnalogRightTriggerGameInputProcessor;

class AnalogInputBuilder : JObjectBase
{
    alias Canvas = javax_microedition_lcdui_Canvas.Canvas;
    alias GameInputProcessor = org_allbinary_game_input_GameInputProcessor.GameInputProcessor;
    alias SpecialUpGameInputProcessor = org_allbinary_game_layer_special_SpecialUpGameInputProcessor.SpecialUpGameInputProcessor;
    alias SpecialDownGameInputProcessor = org_allbinary_game_layer_special_SpecialDownGameInputProcessor.SpecialDownGameInputProcessor;
    alias SpecialRightGameInputProcessor = org_allbinary_game_layer_special_SpecialRightGameInputProcessor.SpecialRightGameInputProcessor;
    alias SpecialLeftGameInputProcessor = org_allbinary_game_layer_special_SpecialLeftGameInputProcessor.SpecialLeftGameInputProcessor;
    alias Special1GameInputProcessor = org_allbinary_game_layer_special_Special1GameInputProcessor.Special1GameInputProcessor;
    alias Special3GameInputProcessor = org_allbinary_game_layer_special_Special3GameInputProcessor.Special3GameInputProcessor;
    alias CollidableDestroyableDamageableLayer = org_allbinary_game_layer_special_CollidableDestroyableDamageableLayer.CollidableDestroyableDamageableLayer;
    alias SpecialAnalogUpGameInputProcessor = org_allbinary_game_layer_special_SpecialAnalogUpGameInputProcessor.SpecialAnalogUpGameInputProcessor;
    alias SpecialAnalogDownGameInputProcessor = org_allbinary_game_layer_special_SpecialAnalogDownGameInputProcessor.SpecialAnalogDownGameInputProcessor;
    alias SpecialAnalogRightGameInputProcessor = org_allbinary_game_layer_special_SpecialAnalogRightGameInputProcessor.SpecialAnalogRightGameInputProcessor;
    alias SpecialAnalogLeftGameInputProcessor = org_allbinary_game_layer_special_SpecialAnalogLeftGameInputProcessor.SpecialAnalogLeftGameInputProcessor;
    alias SpecialAnalogLeftTriggerGameInputProcessor = org_allbinary_game_layer_special_SpecialAnalogLeftTriggerGameInputProcessor.SpecialAnalogLeftTriggerGameInputProcessor;
    alias SpecialAnalogRightTriggerGameInputProcessor = org_allbinary_game_layer_special_SpecialAnalogRightTriggerGameInputProcessor.SpecialAnalogRightTriggerGameInputProcessor;
    private static __gshared AnalogInputBuilder jcell_instance;
    private static ref AnalogInputBuilder instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new AnalogInputBuilder();
}
    

    static AnalogInputBuilder getInstance()
    {
        return AnalogInputBuilder.instance;
    }
    

    void disable(GameInputProcessor[] inputProcessorArray, CollidableDestroyableDamageableLayer collidableDestroyableDamageableLayer)
    {
        inputProcessorArray[Canvas.UP] = new SpecialUpGameInputProcessor(collidableDestroyableDamageableLayer);
        inputProcessorArray[Canvas.DOWN] = new SpecialDownGameInputProcessor(collidableDestroyableDamageableLayer);
        inputProcessorArray[Canvas.RIGHT] = new SpecialRightGameInputProcessor(collidableDestroyableDamageableLayer);
        inputProcessorArray[Canvas.LEFT] = new SpecialLeftGameInputProcessor(collidableDestroyableDamageableLayer);
        inputProcessorArray[Canvas.KEY_NUM0] = new Special1GameInputProcessor(collidableDestroyableDamageableLayer);
        inputProcessorArray[Canvas.KEY_NUM5] = new Special3GameInputProcessor(collidableDestroyableDamageableLayer);
    }
    

    void enable(GameInputProcessor[] inputProcessorArray, CollidableDestroyableDamageableLayer collidableDestroyableDamageableLayer)
    {
        inputProcessorArray[Canvas.UP] = new SpecialAnalogUpGameInputProcessor(collidableDestroyableDamageableLayer);
        inputProcessorArray[Canvas.DOWN] = new SpecialAnalogDownGameInputProcessor(collidableDestroyableDamageableLayer);
        inputProcessorArray[Canvas.RIGHT] = new SpecialAnalogRightGameInputProcessor(collidableDestroyableDamageableLayer);
        inputProcessorArray[Canvas.LEFT] = new SpecialAnalogLeftGameInputProcessor(collidableDestroyableDamageableLayer);
        inputProcessorArray[Canvas.KEY_NUM0] = new SpecialAnalogLeftTriggerGameInputProcessor(collidableDestroyableDamageableLayer);
        inputProcessorArray[Canvas.KEY_NUM5] = new SpecialAnalogRightTriggerGameInputProcessor(collidableDestroyableDamageableLayer);
    }
}

