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
module org_allbinary_game_score_NoHighScoresFactory;

import jall;
static import org_allbinary_game_GameInfo;
static import org_allbinary_logic_communication_log_LogUtil;
static import org_allbinary_game_score_HighScoresBase;
static import org_allbinary_game_score_HighScores;
static import org_allbinary_game_score_HighScoresResultsListener;
static import org_allbinary_game_score_HighScoresHelperBase;
static import org_allbinary_game_score_HighScoresHelperBaseInterface;

class NoHighScoresFactory : org_allbinary_game_score_HighScoresBase.HighScoresBase
{
    alias GameInfo = org_allbinary_game_GameInfo.GameInfo;
    alias LogUtil = org_allbinary_logic_communication_log_LogUtil.LogUtil;
    alias HighScoresBase = org_allbinary_game_score_HighScoresBase.HighScoresBase;
    alias HighScores = org_allbinary_game_score_HighScores.HighScores;
    alias HighScoresResultsListener = org_allbinary_game_score_HighScoresResultsListener.HighScoresResultsListener;
    alias HighScoresHelperBase = org_allbinary_game_score_HighScoresHelperBase.HighScoresHelperBase;
    alias HighScoresHelperBaseInterface = org_allbinary_game_score_HighScoresHelperBaseInterface.HighScoresHelperBaseInterface;
    LogUtil logUtil;
    HighScores[] NO_HIGH_SCORES;
    private static __gshared NoHighScoresFactory jcell_instance;
    private static ref NoHighScoresFactory instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new NoHighScoresFactory();
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_NoHighScoresFactory()
{
    this.logUtil = LogUtil.getInstance();
    this.NO_HIGH_SCORES = new HighScores[](0);
}
    static if (__traits(hasMember, org_allbinary_game_score_HighScoresBase.HighScoresBase, "fetchHighScores") && __traits(getOverloads, org_allbinary_game_score_HighScoresBase.HighScoresBase, "fetchHighScores").length > 0) alias fetchHighScores = org_allbinary_game_score_HighScoresBase.HighScoresBase.fetchHighScores;
    static if (__traits(hasMember, org_allbinary_game_score_HighScoresBase.HighScoresBase, "createHighScoresHelper") && __traits(getOverloads, org_allbinary_game_score_HighScoresBase.HighScoresBase, "createHighScoresHelper").length > 0) alias createHighScoresHelper = org_allbinary_game_score_HighScoresBase.HighScoresBase.createHighScoresHelper;
    

    static NoHighScoresFactory getInstance()
    {
        return NoHighScoresFactory.instance;
    }
    

    this()
    {
        this.jfields_NoHighScoresFactory();
    }
    

    override void fetchHighScores(GameInfo gameInfo, HighScoresResultsListener highScoresResultsListener)
    {
        this.logUtil.putF("Getting No HighScores", this, "fetchHighScores");
        highScoresResultsListener.setHighScoresArray(this.NO_HIGH_SCORES);
    }
    

    override HighScoresHelperBaseInterface createHighScoresHelper()
    {
        return new HighScoresHelperBase();
    }
}

