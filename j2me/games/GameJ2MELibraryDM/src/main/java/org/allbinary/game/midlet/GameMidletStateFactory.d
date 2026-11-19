// Generated Code Do Not Modify
module org_allbinary_game_midlet_GameMidletStateFactory;

import jall;
static import org_allbinary_game_state_GameState;
static import org_allbinary_game_state_GameStateFactory;
static import org_allbinary_logic_communication_log_LogUtil;
static import org_allbinary_logic_string_StringMaker;
static import org_allbinary_logic_string_StringUtil;
static import org_allbinary_string_CommonLabels;

class GameMidletStateFactory : JObjectBase
{
    alias GameState = org_allbinary_game_state_GameState.GameState;
    alias GameStateFactory = org_allbinary_game_state_GameStateFactory.GameStateFactory;
    alias LogUtil = org_allbinary_logic_communication_log_LogUtil.LogUtil;
    alias StringMaker = org_allbinary_logic_string_StringMaker.StringMaker;
    alias StringUtil = org_allbinary_logic_string_StringUtil.StringUtil;
    alias CommonLabels = org_allbinary_string_CommonLabels.CommonLabels;
    LogUtil logUtil;
    private GameState currentGameState;
    private static __gshared GameMidletStateFactory jcell_INSTANCE;
    private static ref GameMidletStateFactory INSTANCE() { jclinit(); return jcell_INSTANCE; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_INSTANCE = new GameMidletStateFactory();
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_GameMidletStateFactory()
{
    this.logUtil = LogUtil.getInstance();
    this.currentGameState = GameStateFactory.getInstance().NO_GAME_STATE;
}
    

    this()
    {
        this.jfields_GameMidletStateFactory();
    }
    

    static GameMidletStateFactory getInstance()
    {
        return GameMidletStateFactory.INSTANCE;
    }
    

    GameState getCurrentGameState()
    {
        return this.currentGameState;
    }
    

    void setCurrentGameState(GameState currentGameState)
    {
        this.logUtil.putF(jstr(new StringMaker().append(CommonLabels.getInstance().CURRENT).append(" GameState: ").append(StringUtil.getInstance().toString(currentGameState))), this, "setCurrentGameState");
        this.currentGameState = currentGameState;
    }
}

