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
module org_allbinary_game_score_displayable_HighScoreUtil;

import jall;
static import javax_microedition_lcdui_Command;
static import javax_microedition_lcdui_CommandListener;
static import org_allbinary_game_GameInfo;
static import org_allbinary_game_score_HighScore;
static import org_allbinary_game_score_HighScoreNamePersistanceSingleton;
static import org_allbinary_game_score_HighScores;
static import org_allbinary_game_score_HighScoresFactoryInterface;
static import org_allbinary_game_score_HighScoresHelperBaseInterface;
static import org_allbinary_game_score_HighScoresResultsListener;
static import org_allbinary_graphics_displayable_MyCanvas;
static import org_allbinary_logic_communication_log_LogUtil;
static import org_allbinary_logic_string_StringMaker;
static import org_allbinary_logic_string_StringUtil;
static import org_allbinary_logic_system_security_licensing_AbeClientInformationInterface;
static import org_allbinary_string_CommonStrings;

class HighScoreUtil : JObjectBase, org_allbinary_game_score_HighScoresResultsListener.HighScoresResultsListener
{
    alias Command = javax_microedition_lcdui_Command.Command;
    alias CommandListener = javax_microedition_lcdui_CommandListener.CommandListener;
    alias GameInfo = org_allbinary_game_GameInfo.GameInfo;
    alias HighScore = org_allbinary_game_score_HighScore.HighScore;
    alias HighScoreNamePersistanceSingleton = org_allbinary_game_score_HighScoreNamePersistanceSingleton.HighScoreNamePersistanceSingleton;
    alias HighScores = org_allbinary_game_score_HighScores.HighScores;
    alias HighScoresFactoryInterface = org_allbinary_game_score_HighScoresFactoryInterface.HighScoresFactoryInterface;
    alias HighScoresHelperBaseInterface = org_allbinary_game_score_HighScoresHelperBaseInterface.HighScoresHelperBaseInterface;
    alias HighScoresResultsListener = org_allbinary_game_score_HighScoresResultsListener.HighScoresResultsListener;
    alias MyCanvas = org_allbinary_graphics_displayable_MyCanvas.MyCanvas;
    alias LogUtil = org_allbinary_logic_communication_log_LogUtil.LogUtil;
    alias StringMaker = org_allbinary_logic_string_StringMaker.StringMaker;
    alias StringUtil = org_allbinary_logic_string_StringUtil.StringUtil;
    alias AbeClientInformationInterface = org_allbinary_logic_system_security_licensing_AbeClientInformationInterface.AbeClientInformationInterface;
    alias CommonStrings = org_allbinary_string_CommonStrings.CommonStrings;
    LogUtil logUtil;
    private CommonStrings commonStrings;
    private HighScoresFactoryInterface highScoresFactoryInterface;
    private HighScores[] highScoresArray;
    private HighScore highScore;
    private AbeClientInformationInterface abeClientInformation;
    private GameInfo gameInfo;
    private HighScoresHelperBaseInterface highScoresHelper;
    private bool firstTime = true;
    private static __gshared Command jcell_SUBMIT_TEXTBOX_COMMAND;
    static ref Command SUBMIT_TEXTBOX_COMMAND() { jclinit(); return jcell_SUBMIT_TEXTBOX_COMMAND; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_SUBMIT_TEXTBOX_COMMAND = new Command("Submit", StringUtil.getInstance().EMPTY_STRING, Command.SCREEN, 1);
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_HighScoreUtil()
{
    this.logUtil = LogUtil.getInstance();
    this.commonStrings = CommonStrings.getInstance();
}
    

    this(HighScoresFactoryInterface highScoresFactoryInterface, HighScoresHelperBaseInterface highScoresHelper, AbeClientInformationInterface abeClientInformation, GameInfo gameInfo, CommandListener cmdListener, string name, HighScore highScore)
    {
        this.jfields_HighScoreUtil();
        this.highScoresFactoryInterface = highScoresFactoryInterface;
        this.highScoresHelper = highScoresHelper;
        this.highScoresArray = this.highScoresHelper.getHighScoresArray();
        this.highScore = highScore;
        this.abeClientInformation = abeClientInformation;
        this.gameInfo = gameInfo;
    }
    

    void setHighScoresArray(HighScores[] highScoresArray)
    {
        this.highScoresArray = highScoresArray;
        this.firstTime = false;
        this.saveHighScore();
    }
    

    void update(string name)
    {
        HighScoreNamePersistanceSingleton.getInstance().save(this.abeClientInformation, this.gameInfo, name);
        this.highScore.setName(name);
    }
    

    void saveHighScore()
    {
        this.logUtil.putF(jstr(new StringMaker().append(this.commonStrings.START).append(StringUtil.getInstance().toString(this.highScore))), this, "saveHighScore");
        int size = cast(int) this.highScoresArray.length;
        if (this.firstTime && size == 0) {
            this.logUtil.putF("Games canvas did not give us any HighScores", this, "saveHighScore");
            this.highScoresFactoryInterface.fetchHighScores(this.gameInfo, this);
            return;
        }
        HighScores highScores;
        string highScoresAsString;
        for (int index = 0; index < size; index++) {
            highScores = this.highScoresArray[index];
            highScores.addHighScore(this.highScore);
            highScoresAsString = jstr(highScores);
            this.logUtil.putF(jstr(new StringMaker().append("Added/Adding Score: ").append(highScoresAsString)), this, "saveHighScore");
        }
        this.highScoresHelper.setHighScoresArray(this.highScoresArray);
    }
    

    void submit(MyCanvas myCanvas)
    {
        CommandListener commandListener = myCanvas.getCustomCommandListener();
        commandListener.commandAction(HighScoreUtil.SUBMIT_TEXTBOX_COMMAND, myCanvas);
    }
}

