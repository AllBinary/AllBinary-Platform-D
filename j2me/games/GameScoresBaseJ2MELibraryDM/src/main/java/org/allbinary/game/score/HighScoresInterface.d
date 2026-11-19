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
module org_allbinary_game_score_HighScoresInterface;

import jall;
static import org_allbinary_util_BasicArrayList;
static import org_allbinary_game_score_HighScore;

interface HighScoresInterface : JObject
{
    alias BasicArrayList = org_allbinary_util_BasicArrayList.BasicArrayList;
    alias HighScore = org_allbinary_game_score_HighScore.HighScore;
    BasicArrayList getList();
    void addHighScore(HighScore newHighScore);
    int getTotal();
    bool isBestScore(HighScore newHighScore);
}

