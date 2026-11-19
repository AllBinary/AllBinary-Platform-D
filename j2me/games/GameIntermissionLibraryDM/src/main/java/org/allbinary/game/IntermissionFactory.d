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
module org_allbinary_game_IntermissionFactory;

import jall;
static import org_allbinary_game_state_GameState;
static import org_allbinary_game_state_GameStateFactory;

class IntermissionFactory : JObjectBase
{
    alias GameState = org_allbinary_game_state_GameState.GameState;
    alias GameStateFactory = org_allbinary_game_state_GameStateFactory.GameStateFactory;
    GameState START_LEVEL_INTERMISSION_GAME_STATE;
    GameState WAIT_LEVEL_INTERMISSION_GAME_STATE;
    GameState SHOW_RESULTS_LEVEL_INTERMISSION_GAME_STATE;
    GameState SHOW_HIGH_SCORE_LEVEL_INTERMISSION_GAME_STATE;
    private static __gshared IntermissionFactory jcell_instance;
    private static ref IntermissionFactory instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new IntermissionFactory();
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_IntermissionFactory()
{
    this.START_LEVEL_INTERMISSION_GAME_STATE = GameStateFactory.getInstance().createGameState("START_LEVEL_INTERMISSION_GAME_STATE");
    this.WAIT_LEVEL_INTERMISSION_GAME_STATE = GameStateFactory.getInstance().createGameState("WAIT_LEVEL_INTERMISSION_GAME_STATE");
    this.SHOW_RESULTS_LEVEL_INTERMISSION_GAME_STATE = GameStateFactory.getInstance().createGameState("SHOW_RESULTS_LEVEL_INTERMISSION_GAME_STATE");
    this.SHOW_HIGH_SCORE_LEVEL_INTERMISSION_GAME_STATE = GameStateFactory.getInstance().createGameState("SHOW_HIGH_SCORE_LEVEL_INTERMISSION_GAME_STATE");
}

this()
{
    this.jfields_IntermissionFactory();
}
    

    static IntermissionFactory getInstance()
    {
        return IntermissionFactory.instance;
    }
}

