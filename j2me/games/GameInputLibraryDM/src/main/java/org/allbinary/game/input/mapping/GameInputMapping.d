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
module org_allbinary_game_input_mapping_GameInputMapping;

import jall;
static import org_allbinary_game_input_GameKey;
static import org_allbinary_logic_string_StringUtil;

class GameInputMapping : JObjectBase
{
    alias GameKey = org_allbinary_game_input_GameKey.GameKey;
    alias StringUtil = org_allbinary_logic_string_StringUtil.StringUtil;
    private string name;
    private GameKey gameKey;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_GameInputMapping()
{
    this.name = StringUtil.getInstance().EMPTY_STRING;
    this.gameKey = GameKey.NULL_GAME_KEY;
}
    

    this(string name, GameKey gameKey)
    {
        this.jfields_GameInputMapping();
        this.setName(name);
        this.setGameKey(gameKey);
    }
    

    private void setGameKey(GameKey gameKey)
    {
        this.gameKey = gameKey;
    }
    

    GameKey getGameKey()
    {
        return this.gameKey;
    }
    

    private void setName(string name)
    {
        this.name = name;
    }
    

    string getName()
    {
        return this.name;
    }
}

