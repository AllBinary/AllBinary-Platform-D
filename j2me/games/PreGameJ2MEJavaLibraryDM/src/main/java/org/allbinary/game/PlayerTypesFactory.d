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
module org_allbinary_game_PlayerTypesFactory;

import jall;
static import org_allbinary_game_PlayerType;

class PlayerTypesFactory : JObjectBase
{
    alias PlayerType = org_allbinary_game_PlayerType.PlayerType;
    PlayerType PLAYER_TYPE_ONE;
    PlayerType PLAYER_TYPE_TWO;
    PlayerType PLAYER_TYPE_THREE;
    private static __gshared PlayerTypesFactory jcell_SINGLETON;
    private static ref PlayerTypesFactory SINGLETON() { jclinit(); return jcell_SINGLETON; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_SINGLETON = new PlayerTypesFactory();
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_PlayerTypesFactory()
{
    this.PLAYER_TYPE_ONE = new PlayerType("Player Type One", 0);
    this.PLAYER_TYPE_TWO = new PlayerType("Player Type Two", 1);
    this.PLAYER_TYPE_THREE = new PlayerType("Player Type Three", 2);
}

this()
{
    this.jfields_PlayerTypesFactory();
}
    

    static PlayerTypesFactory getInstance()
    {
        return PlayerTypesFactory.SINGLETON;
    }
}

