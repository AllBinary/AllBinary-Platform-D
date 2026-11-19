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
module org_allbinary_game_score_HighScoresFactoryInterface;

import jall;
static import org_allbinary_game_GameInfo;
static import org_allbinary_game_score_HighScoresResultsListener;
static import org_allbinary_game_score_HighScoresHelperBaseInterface;

interface HighScoresFactoryInterface : JObject
{
    alias GameInfo = org_allbinary_game_GameInfo.GameInfo;
    alias HighScoresResultsListener = org_allbinary_game_score_HighScoresResultsListener.HighScoresResultsListener;
    alias HighScoresHelperBaseInterface = org_allbinary_game_score_HighScoresHelperBaseInterface.HighScoresHelperBaseInterface;
    void fetchHighScores(GameInfo gameInfo, HighScoresResultsListener highScoresResultsListener);
    void fetchHighScoresPreload(GameInfo gameInfo, HighScoresResultsListener highScoresResultsListener, bool preload);
    HighScoresHelperBaseInterface createHighScoresHelper();
}

