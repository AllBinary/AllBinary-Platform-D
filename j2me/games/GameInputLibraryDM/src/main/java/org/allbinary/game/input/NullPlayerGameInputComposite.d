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
module org_allbinary_game_input_NullPlayerGameInputComposite;

import jall;
static import org_allbinary_layer_AllBinaryLayerManager;
static import org_allbinary_logic_string_StringUtil;
static import org_allbinary_game_input_PlayerGameInputCompositeInterface;
static import org_allbinary_game_input_NoPlayerGameInput;
static import org_allbinary_game_input_PlayerGameInput;

class NullPlayerGameInputComposite : JObjectBase, org_allbinary_game_input_PlayerGameInputCompositeInterface.PlayerGameInputCompositeInterface
{
    alias AllBinaryLayerManager = org_allbinary_layer_AllBinaryLayerManager.AllBinaryLayerManager;
    alias StringUtil = org_allbinary_logic_string_StringUtil.StringUtil;
    alias PlayerGameInputCompositeInterface = org_allbinary_game_input_PlayerGameInputCompositeInterface.PlayerGameInputCompositeInterface;
    alias NoPlayerGameInput = org_allbinary_game_input_NoPlayerGameInput.NoPlayerGameInput;
    alias PlayerGameInput = org_allbinary_game_input_PlayerGameInput.PlayerGameInput;
    private static __gshared NullPlayerGameInputComposite jcell_NULL_PLAYER_GAME_INPUT_COMPOSITE;
    static ref NullPlayerGameInputComposite NULL_PLAYER_GAME_INPUT_COMPOSITE() { jclinit(); return jcell_NULL_PLAYER_GAME_INPUT_COMPOSITE; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_NULL_PLAYER_GAME_INPUT_COMPOSITE = new NullPlayerGameInputComposite();
}
    

    string getName()
    {
        return StringUtil.getInstance().EMPTY_STRING;
    }
    

    void processInput(AllBinaryLayerManager layerManager)
    {
    }
    

    void initInputProcessors()
    {
    }
    

    PlayerGameInput getPlayerGameInput()
    {
        return NoPlayerGameInput.getInstance();
    }
}

