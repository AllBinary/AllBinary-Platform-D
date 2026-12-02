// Generated Code Do Not Modify
module org_allbinary_game_score_BasicHighScoresFactory;

import jall;
static import org_allbinary_game_GameInfo;
static import org_allbinary_logic_communication_log_LogUtil;
static import org_allbinary_logic_system_SoftwareInformation;
static import org_allbinary_logic_system_security_licensing_AbeClientInformationInterface;
static import org_allbinary_game_score_HighScoresBase;
static import org_allbinary_game_score_HighScores;
static import org_allbinary_game_score_HighScoresResultsListener;
static import org_allbinary_game_score_RecordStoreHighScores;
static import org_allbinary_game_score_ScoreComparator;
static import org_allbinary_game_score_HighScoresHelper2;
static import org_allbinary_game_score_HighScoresHelperBaseInterface;

class BasicHighScoresFactory : org_allbinary_game_score_HighScoresBase.HighScoresBase
{
    alias GameInfo = org_allbinary_game_GameInfo.GameInfo;
    alias LogUtil = org_allbinary_logic_communication_log_LogUtil.LogUtil;
    alias SoftwareInformation = org_allbinary_logic_system_SoftwareInformation.SoftwareInformation;
    alias AbeClientInformationInterface = org_allbinary_logic_system_security_licensing_AbeClientInformationInterface.AbeClientInformationInterface;
    alias HighScoresBase = org_allbinary_game_score_HighScoresBase.HighScoresBase;
    alias HighScores = org_allbinary_game_score_HighScores.HighScores;
    alias HighScoresResultsListener = org_allbinary_game_score_HighScoresResultsListener.HighScoresResultsListener;
    alias RecordStoreHighScores = org_allbinary_game_score_RecordStoreHighScores.RecordStoreHighScores;
    alias ScoreComparator = org_allbinary_game_score_ScoreComparator.ScoreComparator;
    alias HighScoresHelper2 = org_allbinary_game_score_HighScoresHelper2.HighScoresHelper2;
    alias HighScoresHelperBaseInterface = org_allbinary_game_score_HighScoresHelperBaseInterface.HighScoresHelperBaseInterface;
    LogUtil logUtil;
    private AbeClientInformationInterface abeClientInformation;
    private HighScores[] highScoresArray;
    private string TOP = "Top";
    private string SCORES = "Scores";
    private string PERSONAL_HIGH_SCORES = "Personal Top Scores";
    private string FETCH = "fetchHighScores";

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_BasicHighScoresFactory()
{
    this.logUtil = LogUtil.getInstance();
    this.highScoresArray = new HighScores[](1);
}
    static if (__traits(hasMember, org_allbinary_game_score_HighScoresBase.HighScoresBase, "fetchHighScores") && __traits(getOverloads, org_allbinary_game_score_HighScoresBase.HighScoresBase, "fetchHighScores").length > 0) alias fetchHighScores = org_allbinary_game_score_HighScoresBase.HighScoresBase.fetchHighScores;
    static if (__traits(hasMember, org_allbinary_game_score_HighScoresBase.HighScoresBase, "fetchHighScoresPreload") && __traits(getOverloads, org_allbinary_game_score_HighScoresBase.HighScoresBase, "fetchHighScoresPreload").length > 0) alias fetchHighScoresPreload = org_allbinary_game_score_HighScoresBase.HighScoresBase.fetchHighScoresPreload;
    static if (__traits(hasMember, org_allbinary_game_score_HighScoresBase.HighScoresBase, "createHighScoresHelper") && __traits(getOverloads, org_allbinary_game_score_HighScoresBase.HighScoresBase, "createHighScoresHelper").length > 0) alias createHighScoresHelper = org_allbinary_game_score_HighScoresBase.HighScoresBase.createHighScoresHelper;
    

    this(AbeClientInformationInterface abeClientInformation, SoftwareInformation softwareInformation)
    {
        this.jfields_BasicHighScoresFactory();
        this.abeClientInformation = abeClientInformation;
    }
    

    override void fetchHighScores(GameInfo gameInfo, HighScoresResultsListener highScoresResultsListener)
    {
        this.logUtil.putF("Getting Local HighScores", this, this.FETCH);
        this.fetchHighScoresPreload(gameInfo, highScoresResultsListener, true);
    }
    

    override void fetchHighScoresPreload(GameInfo gameInfo, HighScoresResultsListener highScoresResultsListener, bool preload)
    {
        try {
            this.highScoresArray[0] = RecordStoreHighScores.getInstance(this.abeClientInformation, gameInfo, this.TOP, this.PERSONAL_HIGH_SCORES, this.SCORES, new ScoreComparator(true));
            highScoresResultsListener.setHighScoresArray(this.highScoresArray);
        } catch (JException e) {
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.FETCH, e);
        }
    }
    

    override HighScoresHelperBaseInterface createHighScoresHelper()
    {
        return new HighScoresHelper2();
    }
    

    static bool loaded(int index2)
    {
        if (index2 >= 0) {
            return true;
        }
        return false;
    }
}

