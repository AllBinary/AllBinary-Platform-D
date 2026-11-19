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
module org_allbinary_game_score_HighScoresBase;

import jall;
static import org_allbinary_game_GameInfo;
static import org_allbinary_string_CommonStrings;
static import org_allbinary_game_score_HighScoresFactoryInterface;
static import org_allbinary_game_score_HighScoresResultsListener;
static import org_allbinary_game_score_HighScoresHelperBaseInterface;

class HighScoresBase : JObjectBase, org_allbinary_game_score_HighScoresFactoryInterface.HighScoresFactoryInterface
{
    alias GameInfo = org_allbinary_game_GameInfo.GameInfo;
    alias CommonStrings = org_allbinary_string_CommonStrings.CommonStrings;
    alias HighScoresFactoryInterface = org_allbinary_game_score_HighScoresFactoryInterface.HighScoresFactoryInterface;
    alias HighScoresResultsListener = org_allbinary_game_score_HighScoresResultsListener.HighScoresResultsListener;
    alias HighScoresHelperBaseInterface = org_allbinary_game_score_HighScoresHelperBaseInterface.HighScoresHelperBaseInterface;
    CommonStrings commonStrings;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_HighScoresBase()
{
    this.commonStrings = CommonStrings.getInstance();
}
    

    this()
    {
        this.jfields_HighScoresBase();
    }
    

    void fetchHighScores(GameInfo gameInfo, HighScoresResultsListener highScoresResultsListener)
    {
        throw jthrowable(new JRuntimeException());
    }
    

    void fetchHighScoresPreload(GameInfo gameInfo, HighScoresResultsListener highScoresResultsListener, bool preload)
    {
        throw jthrowable(new JRuntimeException());
    }
    

    HighScoresHelperBaseInterface createHighScoresHelper()
    {
        throw jthrowable(new JRuntimeException());
    }
}

