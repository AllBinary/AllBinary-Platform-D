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
module org_allbinary_game_BasicHighScoresGameInfoFactory;

import jall;
static import org_allbinary_game_GameInfo;
static import org_allbinary_game_GameTypeFactory;
static import org_allbinary_game_GameMode;
static import org_allbinary_game_PlayerTypesFactory;

class BasicHighScoresGameInfoFactory : JObjectBase
{
    alias GameInfo = org_allbinary_game_GameInfo.GameInfo;
    alias GameTypeFactory = org_allbinary_game_GameTypeFactory.GameTypeFactory;
    alias GameMode = org_allbinary_game_GameMode.GameMode;
    alias PlayerTypesFactory = org_allbinary_game_PlayerTypesFactory.PlayerTypesFactory;
    GameInfo MULTI_PLAYER_SERVER;
    GameInfo SINGLE_PLAYER_SERVER;
    private static __gshared BasicHighScoresGameInfoFactory jcell_SINGLETON;
    private static ref BasicHighScoresGameInfoFactory SINGLETON() { jclinit(); return jcell_SINGLETON; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_SINGLETON = new BasicHighScoresGameInfoFactory();
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_BasicHighScoresGameInfoFactory()
{
    this.MULTI_PLAYER_SERVER = new GameInfo(GameTypeFactory.getInstance().MULTI_PLAYER, GameMode.SERVER, PlayerTypesFactory.getInstance().PLAYER_TYPE_ONE, 0, 0);
    this.SINGLE_PLAYER_SERVER = new GameInfo(GameTypeFactory.getInstance().SINGLE_PLAYER, GameMode.SERVER, PlayerTypesFactory.getInstance().PLAYER_TYPE_ONE, 0, 0);
}

this()
{
    this.jfields_BasicHighScoresGameInfoFactory();
}
    

    static BasicHighScoresGameInfoFactory getInstance()
    {
        return BasicHighScoresGameInfoFactory.SINGLETON;
    }
}

