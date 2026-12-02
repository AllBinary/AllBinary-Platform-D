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
module org_allbinary_game_input_SelectRTSLayerVisitorFactory;

import jall;
static import org_allbinary_logic_util_visitor_Visitor;
static import org_allbinary_game_input_SelectRTSLayerVisitorFactoryInterface;
static import org_allbinary_game_input_SelectRTSLayerVisitor;
static import org_allbinary_game_input_SelectedRTSLayersPlayerGameInput;

class SelectRTSLayerVisitorFactory : JObjectBase, org_allbinary_game_input_SelectRTSLayerVisitorFactoryInterface.SelectRTSLayerVisitorFactoryInterface
{
    alias Visitor = org_allbinary_logic_util_visitor_Visitor.Visitor;
    alias SelectRTSLayerVisitorFactoryInterface = org_allbinary_game_input_SelectRTSLayerVisitorFactoryInterface.SelectRTSLayerVisitorFactoryInterface;
    alias SelectRTSLayerVisitor = org_allbinary_game_input_SelectRTSLayerVisitor.SelectRTSLayerVisitor;
    alias SelectedRTSLayersPlayerGameInput = org_allbinary_game_input_SelectedRTSLayersPlayerGameInput.SelectedRTSLayersPlayerGameInput;
    private static __gshared SelectRTSLayerVisitorFactory jcell_instance;
    private static ref SelectRTSLayerVisitorFactory instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new SelectRTSLayerVisitorFactory();
}
    

    static SelectRTSLayerVisitorFactory getInstance()
    {
        return SelectRTSLayerVisitorFactory.instance;
    }
    

    this()
    {
    }
    

    Visitor create(SelectedRTSLayersPlayerGameInput selectedRTSLayersPlayerGameInput)
    {
        return new SelectRTSLayerVisitor();
    }
}

