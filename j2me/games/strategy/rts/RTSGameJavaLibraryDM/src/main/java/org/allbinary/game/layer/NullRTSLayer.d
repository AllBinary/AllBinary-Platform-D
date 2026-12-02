/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2025 AllBinary 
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
module org_allbinary_game_layer_NullRTSLayer;

import jall;
static import org_allbinary_game_ag_layer_hud_basic_notification_GameNotificationHud;
static import org_allbinary_game_combat_destroy_event_DestroyedEvent;
static import org_allbinary_game_input_PlayerGameInput;
static import org_allbinary_game_input_form_NullRTSFormInputFactory;
static import org_allbinary_game_input_form_RTSFormInput;
static import org_allbinary_game_layer_capital_Capital;
static import org_allbinary_graphics_form_ScrollSelectionForm;
static import org_allbinary_layer_AllBinaryLayerManager;
static import org_allbinary_logic_util_event_AllBinaryEventObject;
static import org_allbinary_media_audio_Sound;
static import org_allbinary_game_layer_NullPathFindingLayer;
static import org_allbinary_game_layer_RTSPlayerLayerInterface;
static import org_allbinary_game_layer_PlayerOwnedRTSLayers;

class NullRTSLayer : org_allbinary_game_layer_NullPathFindingLayer.NullPathFindingLayer, org_allbinary_game_layer_RTSPlayerLayerInterface.RTSPlayerLayerInterface
{
    alias GameNotificationHud = org_allbinary_game_ag_layer_hud_basic_notification_GameNotificationHud.GameNotificationHud;
    alias DestroyedEvent = org_allbinary_game_combat_destroy_event_DestroyedEvent.DestroyedEvent;
    alias PlayerGameInput = org_allbinary_game_input_PlayerGameInput.PlayerGameInput;
    alias NullRTSFormInputFactory = org_allbinary_game_input_form_NullRTSFormInputFactory.NullRTSFormInputFactory;
    alias RTSFormInput = org_allbinary_game_input_form_RTSFormInput.RTSFormInput;
    alias Capital = org_allbinary_game_layer_capital_Capital.Capital;
    alias ScrollSelectionForm = org_allbinary_graphics_form_ScrollSelectionForm.ScrollSelectionForm;
    alias AllBinaryLayerManager = org_allbinary_layer_AllBinaryLayerManager.AllBinaryLayerManager;
    alias AllBinaryEventObject = org_allbinary_logic_util_event_AllBinaryEventObject.AllBinaryEventObject;
    alias Sound = org_allbinary_media_audio_Sound.Sound;
    alias NullPathFindingLayer = org_allbinary_game_layer_NullPathFindingLayer.NullPathFindingLayer;
    alias RTSPlayerLayerInterface = org_allbinary_game_layer_RTSPlayerLayerInterface.RTSPlayerLayerInterface;
    alias PlayerOwnedRTSLayers = org_allbinary_game_layer_PlayerOwnedRTSLayers.PlayerOwnedRTSLayers;
    private static __gshared NullRTSLayer jcell_NULL_RTS_LAYER;
    static ref NullRTSLayer NULL_RTS_LAYER() { jclinit(); return jcell_NULL_RTS_LAYER; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_NULL_RTS_LAYER = new NullRTSLayer();
}
    static if (__traits(hasMember, org_allbinary_game_layer_NullPathFindingLayer.NullPathFindingLayer, "getName") && __traits(getOverloads, org_allbinary_game_layer_NullPathFindingLayer.NullPathFindingLayer, "getName").length > 0) alias getName = org_allbinary_game_layer_NullPathFindingLayer.NullPathFindingLayer.getName;
    

    override string getName()
    {
        throw jthrowable(new JRuntimeException());
    }
    

    void processInput(AllBinaryLayerManager layerManager)
    {
        throw jthrowable(new JRuntimeException());
    }
    

    void initInputProcessors()
    {
        throw jthrowable(new JRuntimeException());
    }
    

    GameNotificationHud getGameNotificationHud()
    {
        throw jthrowable(new JRuntimeException());
    }
    

    ScrollSelectionForm getCurrentScrollSelectionForm()
    {
        throw jthrowable(new JRuntimeException());
    }
    

    void setCurrentScrollSelectionForm(ScrollSelectionForm currentScrollSelectionForm)
    {
        throw jthrowable(new JRuntimeException());
    }
    

    ScrollSelectionForm getBuildingScrollSelectionForm()
    {
        throw jthrowable(new JRuntimeException());
    }
    

    PlayerGameInput getPlayerGameInput()
    {
        throw jthrowable(new JRuntimeException());
    }
    

    void onEvent(AllBinaryEventObject eventObject)
    {
        throw jthrowable(new JRuntimeException());
    }
    

    void onDestroyed(DestroyedEvent destroyedEvent)
    {
        throw jthrowable(new JRuntimeException());
    }
    

    void processTick(AllBinaryLayerManager allBinaryLayerManager)
    {
        throw jthrowable(new JRuntimeException());
    }
    

    Capital getCapital()
    {
        throw jthrowable(new JRuntimeException());
    }
    

    RTSFormInput getRTSFormInput()
    {
        return NullRTSFormInputFactory.getInstance();
    }
    

    void add(Sound sound)
    {
        throw jthrowable(new JRuntimeException());
    }
    

    PlayerOwnedRTSLayers getPlayerOwnedRTSLayers()
    {
        throw jthrowable(new JRuntimeException());
    }
    

    bool implmentsArtificialIntelligenceCompositeInterface()
    {
        throw jthrowable(new JRuntimeException());
    }
}

