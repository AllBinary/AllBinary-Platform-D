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
module org_allbinary_game_layer_special_SpecialGameInputFactory;

import jall;
static import org_allbinary_game_layer_special_SpecialGameInput;

class SpecialGameInputFactory : JObjectBase
{
    alias SpecialGameInput = org_allbinary_game_layer_special_SpecialGameInput.SpecialGameInput;
    private static __gshared SpecialGameInput jcell_NO_SPECIAL_GAME_INPUT;
    static ref SpecialGameInput NO_SPECIAL_GAME_INPUT() { jclinit(); return jcell_NO_SPECIAL_GAME_INPUT; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_NO_SPECIAL_GAME_INPUT = new SpecialGameInput();
}
}

