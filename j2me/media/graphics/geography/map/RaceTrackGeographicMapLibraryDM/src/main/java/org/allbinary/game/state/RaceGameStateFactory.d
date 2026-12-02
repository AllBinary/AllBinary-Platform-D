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
module org_allbinary_game_state_RaceGameStateFactory;

import jall;
static import org_allbinary_logic_NullUtil;
static import org_allbinary_game_state_GameStateFactory;
static import org_allbinary_game_state_GameState;

class RaceGameStateFactory : JObjectBase
{
    alias NullUtil = org_allbinary_logic_NullUtil.NullUtil;
    alias GameStateFactory = org_allbinary_game_state_GameStateFactory.GameStateFactory;
    alias GameState = org_allbinary_game_state_GameState.GameState;
    GameState START_GAME_STATE;
    GameState YELLOW_LIGHT_GAME_STATE;
    GameState RED_LIGHT_GAME_STATE;
    private static __gshared JObject jcell_instance;
    private static ref JObject instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = NullUtil.getInstance().NULL_OBJECT;
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_RaceGameStateFactory()
{
    this.START_GAME_STATE = GameStateFactory.getInstance().createGameState("START_GAME_STATE");
    this.YELLOW_LIGHT_GAME_STATE = GameStateFactory.getInstance().createGameState("YELLOW_LIGHT_GAME_STATE");
    this.RED_LIGHT_GAME_STATE = GameStateFactory.getInstance().createGameState("RED_LIGHT_GAME_STATE");
}

this()
{
    this.jfields_RaceGameStateFactory();
}
    

    static RaceGameStateFactory getInstance()
    {
        if (RaceGameStateFactory.instance is NullUtil.getInstance().NULL_OBJECT) {
            RaceGameStateFactory.instance = new RaceGameStateFactory();
        }
        return jcast!(RaceGameStateFactory)(RaceGameStateFactory.instance);
    }
}

