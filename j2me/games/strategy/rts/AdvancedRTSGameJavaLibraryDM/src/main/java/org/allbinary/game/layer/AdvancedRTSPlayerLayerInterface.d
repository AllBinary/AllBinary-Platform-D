/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2006 AllBinary 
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
module org_allbinary_game_layer_AdvancedRTSPlayerLayerInterface;

import jall;
static import org_allbinary_game_GameType;
static import org_allbinary_graphics_color_BasicColor;
static import org_allbinary_game_layer_RTSPlayerLayerInterface;
static import org_allbinary_game_layer_AdvancedPlayerOwnedRTSLayers;

interface AdvancedRTSPlayerLayerInterface : JObject, org_allbinary_game_layer_RTSPlayerLayerInterface.RTSPlayerLayerInterface
{
    alias GameType = org_allbinary_game_GameType.GameType;
    alias BasicColor = org_allbinary_graphics_color_BasicColor.BasicColor;
    alias RTSPlayerLayerInterface = org_allbinary_game_layer_RTSPlayerLayerInterface.RTSPlayerLayerInterface;
    alias AdvancedPlayerOwnedRTSLayers = org_allbinary_game_layer_AdvancedPlayerOwnedRTSLayers.AdvancedPlayerOwnedRTSLayers;
    AdvancedPlayerOwnedRTSLayers getAdvancedPlayerOwnedRTSLayers();
    bool isLocalPlayer();
    GameType getGameType();
    BasicColor getDecalBasicColor();
}

