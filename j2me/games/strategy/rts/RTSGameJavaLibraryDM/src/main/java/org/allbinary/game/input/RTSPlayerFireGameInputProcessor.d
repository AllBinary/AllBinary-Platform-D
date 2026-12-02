/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2003 AllBinary 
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
module org_allbinary_game_input_RTSPlayerFireGameInputProcessor;

import jall;
static import org_allbinary_game_input_event_GameKeyEvent;
static import org_allbinary_layer_AllBinaryLayerManager;
static import org_allbinary_game_input_RTSPlayerGameInputProcessor;
static import org_allbinary_game_input_RTSPlayerGameInput;

class RTSPlayerFireGameInputProcessor : org_allbinary_game_input_RTSPlayerGameInputProcessor.RTSPlayerGameInputProcessor
{
    alias GameKeyEvent = org_allbinary_game_input_event_GameKeyEvent.GameKeyEvent;
    alias AllBinaryLayerManager = org_allbinary_layer_AllBinaryLayerManager.AllBinaryLayerManager;
    alias RTSPlayerGameInputProcessor = org_allbinary_game_input_RTSPlayerGameInputProcessor.RTSPlayerGameInputProcessor;
    alias RTSPlayerGameInput = org_allbinary_game_input_RTSPlayerGameInput.RTSPlayerGameInput;
    static if (__traits(hasMember, org_allbinary_game_input_RTSPlayerGameInputProcessor.RTSPlayerGameInputProcessor, "processEvent") && __traits(getOverloads, org_allbinary_game_input_RTSPlayerGameInputProcessor.RTSPlayerGameInputProcessor, "processEvent").length > 0) alias processEvent = org_allbinary_game_input_RTSPlayerGameInputProcessor.RTSPlayerGameInputProcessor.processEvent;
    

    this(RTSPlayerGameInput rtsPlayerGameInput)
    {
        super(rtsPlayerGameInput);
    }
    

    override void processEvent(AllBinaryLayerManager allbinaryLayerManager, GameKeyEvent gameKeyEvent)
    {
        this.rtsPlayerGameInput.addForRemoval(gameKeyEvent);
    }
}

