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
module org_allbinary_game_GameInfo;

import jall;
static import org_allbinary_logic_communication_log_LogUtil;
static import org_allbinary_logic_string_StringMaker;
static import org_allbinary_logic_string_StringUtil;
static import org_allbinary_string_CommonSeps;
static import org_allbinary_logic_StdUtil;
static import org_allbinary_string_CommonLabels;
static import org_allbinary_util_ABHashtable;
static import org_allbinary_game_GameTypeFactory;
static import org_allbinary_game_GameMode;
static import org_allbinary_game_PlayerTypesFactory;
static import org_allbinary_game_GameInfoData;
static import org_allbinary_game_GameType;
static import org_allbinary_game_PlayerType;

class GameInfo : JObjectBase
{
    alias LogUtil = org_allbinary_logic_communication_log_LogUtil.LogUtil;
    alias StringMaker = org_allbinary_logic_string_StringMaker.StringMaker;
    alias StringUtil = org_allbinary_logic_string_StringUtil.StringUtil;
    alias CommonSeps = org_allbinary_string_CommonSeps.CommonSeps;
    alias StdUtil = org_allbinary_logic_StdUtil.StdUtil;
    alias CommonLabels = org_allbinary_string_CommonLabels.CommonLabels;
    alias ABHashtable = org_allbinary_util_ABHashtable.ABHashtable;
    alias GameTypeFactory = org_allbinary_game_GameTypeFactory.GameTypeFactory;
    alias GameMode = org_allbinary_game_GameMode.GameMode;
    alias PlayerTypesFactory = org_allbinary_game_PlayerTypesFactory.PlayerTypesFactory;
    alias GameInfoData = org_allbinary_game_GameInfoData.GameInfoData;
    alias GameType = org_allbinary_game_GameType.GameType;
    alias PlayerType = org_allbinary_game_PlayerType.PlayerType;
    LogUtil logUtil;
    private GameInfoData gameInfoData;
    private GameType gameType;
    private GameMode gameMode;
    private PlayerType playerType;
    private int highestLevel;
    private int currentLevel;
    private string NEW_LEVEL = "New Level: ";
    private string SET_CURRENT_LEVEL = "setCurrentLevel";
    private string NEXT_GAME_LEVEL = "nextGameLevel";
    private static __gshared GameInfo jcell_NONE;
    static ref GameInfo NONE() { jclinit(); return jcell_NONE; }
    enum string LEVEL_NAME = "LEVEL";
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_NONE = new GameInfo(GameTypeFactory.getInstance().NONE, GameMode.NONE, PlayerTypesFactory.getInstance().PLAYER_TYPE_ONE, -1, -1);
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_GameInfo()
{
    this.logUtil = LogUtil.getInstance();
    this.gameInfoData = GameInfoData.getInstance();
}
    

    this(GameType gameType, GameMode gameMode, PlayerType playerType, int highestLevel, int currentLevel)
    {
        this.jfields_GameInfo();
        this.gameType = gameType;
        this.gameMode = gameMode;
        this.setHighestLevel(highestLevel);
        this.currentLevel = currentLevel;
        this.playerType = playerType;
    }
    

    GameType getGameType()
    {
        return this.gameType;
    }
    

    GameMode getGameMode()
    {
        return this.gameMode;
    }
    

    PlayerType getPlayerType()
    {
        return this.playerType;
    }
    

    int getHighestLevel()
    {
        return this.highestLevel;
    }
    

    void setHighestLevel(int highestLevel)
    {
        this.highestLevel = highestLevel;
    }
    

    int getCurrentLevel()
    {
        return this.currentLevel;
    }
    

    void setCurrentLevel(int currentLevel)
    {
        this.currentLevel = currentLevel;
        this.logUtil.putF(jstr(new StringMaker().append(this.NEW_LEVEL).appendint(this.getCurrentLevel())), this, this.SET_CURRENT_LEVEL);
    }
    

    void nextGameLevel()
    {
        if (this.getCurrentLevel() < this.getHighestLevel()) {
            this.currentLevel++;
        }
        this.logUtil.putF(jstr(new StringMaker().append(CommonLabels.getInstance().NEXT).append(CommonSeps.getInstance().SPACE).append(this.NEW_LEVEL).appendint(this.getCurrentLevel())), this, this.NEXT_GAME_LEVEL);
    }
    

    void previousGameLevel()
    {
        if (this.getCurrentLevel() > 1) {
            this.currentLevel--;
        }
    }
    

    bool isLastLevel()
    {
        if (this.getCurrentLevel() >= this.getHighestLevel()) {
            return true;
        } else {
            return false;
        }
        return false;
    }
    

    ABHashtable toHashtable()
    {
        ABHashtable hashtable = StdUtil.getInstance().createHashtable();
        hashtable.put(this.gameInfoData.GAME_TYPE, jstr(this.getGameType()));
        hashtable.put(this.gameInfoData.GAME_MODE, jstr(this.gameMode));
        hashtable.put(this.gameInfoData.PLAYER_TYPE, jstr(this.playerType));
        hashtable.put(this.gameInfoData.HIGHEST_LEVEL, Integer.toString(this.getHighestLevel()));
        hashtable.put(this.gameInfoData.CURRENT_LEVEL, Integer.toString(this.currentLevel));
        return hashtable;
    }
    

    override string toString()
    {
        StringMaker stringBuffer = new StringMaker();
        CommonSeps commonSeps = CommonSeps.getInstance();
        stringBuffer.append(this.gameInfoData.GAME_TYPE);
        stringBuffer.append(commonSeps.EQUALS);
        stringBuffer.append(jstr(this.getGameType()));
        stringBuffer.append(commonSeps.COMMA_SEP);
        stringBuffer.append(this.gameInfoData.GAME_MODE);
        stringBuffer.append(commonSeps.EQUALS);
        stringBuffer.append(jstr(this.gameMode));
        stringBuffer.append(commonSeps.COMMA_SEP);
        stringBuffer.append(this.gameInfoData.PLAYER_TYPE);
        stringBuffer.append(commonSeps.EQUALS);
        stringBuffer.append(StringUtil.getInstance().toString(this.playerType));
        stringBuffer.append(commonSeps.COMMA_SEP);
        stringBuffer.append(this.gameInfoData.HIGHEST_LEVEL);
        stringBuffer.append(commonSeps.EQUALS);
        stringBuffer.appendint(this.getHighestLevel());
        stringBuffer.append(commonSeps.COMMA_SEP);
        stringBuffer.append(this.gameInfoData.CURRENT_LEVEL);
        stringBuffer.append(commonSeps.EQUALS);
        stringBuffer.appendint(this.currentLevel);
        return jstr(stringBuffer);
    }
}

