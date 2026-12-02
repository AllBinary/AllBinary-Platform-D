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
module org_allbinary_game_layer_RTSPlayerLayerInterface;

import jall;
static import org_allbinary_game_ag_layer_hud_basic_notification_GameNotificationHudCompositeInterface;
static import org_allbinary_game_input_BuildMenuCompositeInterface;
static import org_allbinary_game_input_form_RTSFormInput;
static import org_allbinary_game_layer_capital_Capital;
static import org_allbinary_game_combat_destroy_event_DestroyedEventListenerInterface;
static import org_allbinary_game_input_PlayerGameInputCompositeInterface;
static import org_allbinary_game_tick_TickableInterface;
static import org_allbinary_media_audio_Sound;
static import org_allbinary_game_layer_PathFindingLayerInterface;
static import org_allbinary_game_layer_PlayerOwnedRTSLayers;

interface RTSPlayerLayerInterface : JObject, org_allbinary_game_ag_layer_hud_basic_notification_GameNotificationHudCompositeInterface.GameNotificationHudCompositeInterface, org_allbinary_game_input_BuildMenuCompositeInterface.BuildMenuCompositeInterface, org_allbinary_game_input_PlayerGameInputCompositeInterface.PlayerGameInputCompositeInterface, org_allbinary_game_combat_destroy_event_DestroyedEventListenerInterface.DestroyedEventListenerInterface, org_allbinary_game_tick_TickableInterface.TickableInterface, org_allbinary_game_layer_PathFindingLayerInterface.PathFindingLayerInterface
{
    alias GameNotificationHudCompositeInterface = org_allbinary_game_ag_layer_hud_basic_notification_GameNotificationHudCompositeInterface.GameNotificationHudCompositeInterface;
    alias BuildMenuCompositeInterface = org_allbinary_game_input_BuildMenuCompositeInterface.BuildMenuCompositeInterface;
    alias RTSFormInput = org_allbinary_game_input_form_RTSFormInput.RTSFormInput;
    alias Capital = org_allbinary_game_layer_capital_Capital.Capital;
    alias DestroyedEventListenerInterface = org_allbinary_game_combat_destroy_event_DestroyedEventListenerInterface.DestroyedEventListenerInterface;
    alias PlayerGameInputCompositeInterface = org_allbinary_game_input_PlayerGameInputCompositeInterface.PlayerGameInputCompositeInterface;
    alias TickableInterface = org_allbinary_game_tick_TickableInterface.TickableInterface;
    alias Sound = org_allbinary_media_audio_Sound.Sound;
    alias PathFindingLayerInterface = org_allbinary_game_layer_PathFindingLayerInterface.PathFindingLayerInterface;
    alias PlayerOwnedRTSLayers = org_allbinary_game_layer_PlayerOwnedRTSLayers.PlayerOwnedRTSLayers;
    Capital getCapital();
    RTSFormInput getRTSFormInput();
    void add(Sound sound);
    PlayerOwnedRTSLayers getPlayerOwnedRTSLayers();
    bool implmentsArtificialIntelligenceCompositeInterface();
}

