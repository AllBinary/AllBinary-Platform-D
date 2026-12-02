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
module org_allbinary_game_input_SelectRTSLayerVisitorFactoryInterface;

import jall;
static import org_allbinary_logic_util_visitor_Visitor;
static import org_allbinary_game_input_SelectedRTSLayersPlayerGameInput;

interface SelectRTSLayerVisitorFactoryInterface : JObject
{
    alias Visitor = org_allbinary_logic_util_visitor_Visitor.Visitor;
    alias SelectedRTSLayersPlayerGameInput = org_allbinary_game_input_SelectedRTSLayersPlayerGameInput.SelectedRTSLayersPlayerGameInput;
    Visitor create(SelectedRTSLayersPlayerGameInput selectedRTSLayersPlayerGameInput);
}

