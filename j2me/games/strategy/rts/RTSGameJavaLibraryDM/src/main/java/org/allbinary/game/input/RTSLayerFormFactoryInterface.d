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
module org_allbinary_game_input_RTSLayerFormFactoryInterface;

import jall;
static import org_allbinary_game_layer_RTSLayer;
static import org_allbinary_graphics_form_ScrollSelectionForm;

interface RTSLayerFormFactoryInterface : JObject
{
    alias RTSLayer = org_allbinary_game_layer_RTSLayer.RTSLayer;
    alias ScrollSelectionForm = org_allbinary_graphics_form_ScrollSelectionForm.ScrollSelectionForm;
    ScrollSelectionForm getInstance(RTSLayer rtsLayer);
}

