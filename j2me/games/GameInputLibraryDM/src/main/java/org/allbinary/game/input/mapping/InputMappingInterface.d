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
module org_allbinary_game_input_mapping_InputMappingInterface;

import jall;
static import org_allbinary_game_input_GameKey;
static import org_allbinary_game_input_Input;

interface InputMappingInterface : JObject
{
    alias GameKey = org_allbinary_game_input_GameKey.GameKey;
    alias Input = org_allbinary_game_input_Input.Input;
    void processInputMapping(GameKey gameKey, Input input);
}

