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
module org_allbinary_game_state_GameStateFactory;

import jall;
static import org_allbinary_logic_NullUtil;
static import org_allbinary_game_state_GameState;

class GameStateFactory : JObjectBase
{
    alias NullUtil = org_allbinary_logic_NullUtil.NullUtil;
    alias GameState = org_allbinary_game_state_GameState.GameState;
    private int index = 0;
    GameState NO_GAME_STATE;
    GameState PLAYING_GAME_STATE;
    GameState SHOW_END_RESULT_GAME_STATE;
    GameState SHOW_HIGH_SCORE_GAME_STATE;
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
private void jfields_GameStateFactory()
{
    this.NO_GAME_STATE = this.createGameState("NO_GAME_STATE");
    this.PLAYING_GAME_STATE = this.createGameState("PLAYING_GAME_STATE");
    this.SHOW_END_RESULT_GAME_STATE = this.createGameState("SHOW_END_RESULT_GAME_STATE");
    this.SHOW_HIGH_SCORE_GAME_STATE = this.createGameState("SHOW_HIGH_SCORE_GAME_STATE");
}
    

    static GameStateFactory getInstance()
    {
        if (GameStateFactory.instance is NullUtil.getInstance().NULL_OBJECT) {
            GameStateFactory.instance = new GameStateFactory();
        }
        return jcast!(GameStateFactory)(GameStateFactory.instance);
    }
    

    this()
    {
        this.jfields_GameStateFactory();
    }
    

    GameState createGameState(string name)
    {
        return new GameState(name, this.index++);
    }
}

