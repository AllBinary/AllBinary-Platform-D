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
module org_allbinary_game_input_ScrollMapRightGameInputProcessor;

import jall;
static import org_allbinary_game_input_event_GameKeyEvent;
static import org_allbinary_layer_AllBinaryLayerManager;
static import org_allbinary_game_input_ScrollMapGameInputProcessor;
static import org_allbinary_game_input_ScrollMapPlayerGameInput;

class ScrollMapRightGameInputProcessor : org_allbinary_game_input_ScrollMapGameInputProcessor.ScrollMapGameInputProcessor
{
    alias GameKeyEvent = org_allbinary_game_input_event_GameKeyEvent.GameKeyEvent;
    alias AllBinaryLayerManager = org_allbinary_layer_AllBinaryLayerManager.AllBinaryLayerManager;
    alias ScrollMapGameInputProcessor = org_allbinary_game_input_ScrollMapGameInputProcessor.ScrollMapGameInputProcessor;
    alias ScrollMapPlayerGameInput = org_allbinary_game_input_ScrollMapPlayerGameInput.ScrollMapPlayerGameInput;
    static if (__traits(hasMember, org_allbinary_game_input_ScrollMapGameInputProcessor.ScrollMapGameInputProcessor, "processEvent") && __traits(getOverloads, org_allbinary_game_input_ScrollMapGameInputProcessor.ScrollMapGameInputProcessor, "processEvent").length > 0) alias processEvent = org_allbinary_game_input_ScrollMapGameInputProcessor.ScrollMapGameInputProcessor.processEvent;
    

    this(ScrollMapPlayerGameInput scrollMapPlayerGameInput)
    {
        super(scrollMapPlayerGameInput);
    }
    

    override void processEvent(AllBinaryLayerManager allbinaryLayerManager, GameKeyEvent gameKeyEvent)
    {
        this.scrollMapPlayerGameInput.right();
    }
}

