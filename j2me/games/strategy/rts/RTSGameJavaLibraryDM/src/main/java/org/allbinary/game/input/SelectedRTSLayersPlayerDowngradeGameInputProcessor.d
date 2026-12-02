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
module org_allbinary_game_input_SelectedRTSLayersPlayerDowngradeGameInputProcessor;

import jall;
static import org_allbinary_game_input_event_GameKeyEvent;
static import org_allbinary_layer_AllBinaryLayerManager;
static import org_allbinary_game_input_SelectedRTSLayersPlayerGameInputProcessor;
static import org_allbinary_game_input_SelectedRTSLayersPlayerGameInput;

class SelectedRTSLayersPlayerDowngradeGameInputProcessor : org_allbinary_game_input_SelectedRTSLayersPlayerGameInputProcessor.SelectedRTSLayersPlayerGameInputProcessor
{
    alias GameKeyEvent = org_allbinary_game_input_event_GameKeyEvent.GameKeyEvent;
    alias AllBinaryLayerManager = org_allbinary_layer_AllBinaryLayerManager.AllBinaryLayerManager;
    alias SelectedRTSLayersPlayerGameInputProcessor = org_allbinary_game_input_SelectedRTSLayersPlayerGameInputProcessor.SelectedRTSLayersPlayerGameInputProcessor;
    alias SelectedRTSLayersPlayerGameInput = org_allbinary_game_input_SelectedRTSLayersPlayerGameInput.SelectedRTSLayersPlayerGameInput;
    static if (__traits(hasMember, org_allbinary_game_input_SelectedRTSLayersPlayerGameInputProcessor.SelectedRTSLayersPlayerGameInputProcessor, "processEvent") && __traits(getOverloads, org_allbinary_game_input_SelectedRTSLayersPlayerGameInputProcessor.SelectedRTSLayersPlayerGameInputProcessor, "processEvent").length > 0) alias processEvent = org_allbinary_game_input_SelectedRTSLayersPlayerGameInputProcessor.SelectedRTSLayersPlayerGameInputProcessor.processEvent;
    

    this(SelectedRTSLayersPlayerGameInput selectedRTSLayersPlayerGameInput)
    {
        super(selectedRTSLayersPlayerGameInput);
    }
    

    override void processEvent(AllBinaryLayerManager allbinaryLayerManager, GameKeyEvent gameKeyEvent)
    {
        this.selectedRTSLayersPlayerGameInput.downgrade();
    }
}

