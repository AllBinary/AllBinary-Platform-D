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
module org_allbinary_game_displayable_canvas_AllBinaryGameCanvasInterface;

import jall;
static import org_allbinary_game_layer_AllBinaryGameLayerManager;
static import org_allbinary_graphics_displayable_DisplayableInterface;

interface AllBinaryGameCanvasInterface : JObject, org_allbinary_graphics_displayable_DisplayableInterface.DisplayableInterface
{
    alias AllBinaryGameLayerManager = org_allbinary_game_layer_AllBinaryGameLayerManager.AllBinaryGameLayerManager;
    alias DisplayableInterface = org_allbinary_graphics_displayable_DisplayableInterface.DisplayableInterface;
    AllBinaryGameLayerManager getLayerManager();
}

