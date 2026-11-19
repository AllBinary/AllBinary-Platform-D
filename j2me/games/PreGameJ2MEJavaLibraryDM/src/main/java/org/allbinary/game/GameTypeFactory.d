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
module org_allbinary_game_GameTypeFactory;

import jall;
static import org_allbinary_logic_string_StringUtil;
static import org_allbinary_game_GameType;

class GameTypeFactory : JObjectBase
{
    alias StringUtil = org_allbinary_logic_string_StringUtil.StringUtil;
    alias GameType = org_allbinary_game_GameType.GameType;
    GameType[] NULL_GAME_TYPE_ARRAY;
    GameType NONE;
    GameType SINGLE_PLAYER;
    GameType MULTI_PLAYER;
    GameType BOT;
    private static __gshared GameTypeFactory jcell_instance;
    private static ref GameTypeFactory instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new GameTypeFactory();
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_GameTypeFactory()
{
    this.NULL_GAME_TYPE_ARRAY = new GameType[](0);
    this.NONE = new GameType(StringUtil.getInstance().NULL_STRING);
    this.SINGLE_PLAYER = new GameType("Single Player");
    this.MULTI_PLAYER = new GameType("Multi Player");
    this.BOT = new GameType("Artificial Player");
}

this()
{
    this.jfields_GameTypeFactory();
}
    

    static GameTypeFactory getInstance()
    {
        return GameTypeFactory.instance;
    }
}

