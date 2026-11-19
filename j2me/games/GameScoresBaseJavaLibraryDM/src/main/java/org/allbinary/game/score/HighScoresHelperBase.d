/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2022 AllBinary 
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
module org_allbinary_game_score_HighScoresHelperBase;

import jall;
static import org_allbinary_logic_communication_log_LogUtil;
static import org_allbinary_logic_string_StringMaker;
static import org_allbinary_string_CommonStrings;
static import org_allbinary_game_score_HighScoresHelperBaseInterface;
static import org_allbinary_game_score_LastFetchHighScoresFactory;
static import org_allbinary_game_score_HighScores;
static import org_allbinary_game_score_NullHighScoresSingletonFactory;

class HighScoresHelperBase : JObjectBase, org_allbinary_game_score_HighScoresHelperBaseInterface.HighScoresHelperBaseInterface
{
    alias LogUtil = org_allbinary_logic_communication_log_LogUtil.LogUtil;
    alias StringMaker = org_allbinary_logic_string_StringMaker.StringMaker;
    alias CommonStrings = org_allbinary_string_CommonStrings.CommonStrings;
    alias HighScoresHelperBaseInterface = org_allbinary_game_score_HighScoresHelperBaseInterface.HighScoresHelperBaseInterface;
    alias LastFetchHighScoresFactory = org_allbinary_game_score_LastFetchHighScoresFactory.LastFetchHighScoresFactory;
    alias HighScores = org_allbinary_game_score_HighScores.HighScores;
    alias NullHighScoresSingletonFactory = org_allbinary_game_score_NullHighScoresSingletonFactory.NullHighScoresSingletonFactory;
    LogUtil logUtil;
    HighScores[] highScoresArrayP;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_HighScoresHelperBase()
{
    this.logUtil = LogUtil.getInstance();
    this.highScoresArrayP = LastFetchHighScoresFactory.getInstance().highScoresArray;
}

this()
{
    this.jfields_HighScoresHelperBase();
}
    

    void setHighScoresArray(HighScores[] highScoresArrayP)
    {
        if (highScoresArrayP !is null) {
            CommonStrings commonStrings = CommonStrings.getInstance();
            this.logUtil.putF(jstr(new StringMaker().append(commonStrings.START).appendint(cast(int) highScoresArrayP.length)), this, "setHighScoresArray");
        } else {
            CommonStrings commonStrings = CommonStrings.getInstance();
            this.logUtil.putF(commonStrings.START, this, "setHighScoresArray");
        }
        this.highScoresArrayP = highScoresArrayP;
    }
    

    HighScores getNextHighScores()
    {
        return NullHighScoresSingletonFactory.getInstance();
    }
    

    bool isAnyHighScores()
    {
        throw jthrowable(new JRuntimeException());
    }
    

    void setSelectedHighScores(HighScores selectedHighScores)
    {
    }
    

    HighScores getSelectedHighScores()
    {
        return NullHighScoresSingletonFactory.getInstance();
    }
    

    HighScores[] getHighScoresArray()
    {
        return this.highScoresArrayP;
    }
    

    void selectHighScores()
    {
    }
}

