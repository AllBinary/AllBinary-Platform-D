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
module org_allbinary_game_score_HighScoresHelperBaseInterface;

import jall;
static import org_allbinary_game_score_HighScoresResultsListener;
static import org_allbinary_game_score_HighScores;

interface HighScoresHelperBaseInterface : JObject, org_allbinary_game_score_HighScoresResultsListener.HighScoresResultsListener
{
    alias HighScoresResultsListener = org_allbinary_game_score_HighScoresResultsListener.HighScoresResultsListener;
    alias HighScores = org_allbinary_game_score_HighScores.HighScores;
    void setSelectedHighScores(HighScores selectedHighScores);
    HighScores[] getHighScoresArray();
    HighScores getSelectedHighScores();
}

