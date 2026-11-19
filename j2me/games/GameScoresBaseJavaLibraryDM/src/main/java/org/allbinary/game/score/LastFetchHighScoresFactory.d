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
module org_allbinary_game_score_LastFetchHighScoresFactory;

import jall;
static import org_allbinary_logic_NullUtil;
static import org_allbinary_game_score_NoHighScoresFactory;
static import org_allbinary_game_score_HighScores;

class LastFetchHighScoresFactory : JObjectBase
{
    alias NullUtil = org_allbinary_logic_NullUtil.NullUtil;
    alias NoHighScoresFactory = org_allbinary_game_score_NoHighScoresFactory.NoHighScoresFactory;
    alias HighScores = org_allbinary_game_score_HighScores.HighScores;
    HighScores[] highScoresArray;
    private static __gshared JObject jcell_instance;
    private static ref JObject instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = NullUtil.getInstance().NULL_OBJECT;
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_LastFetchHighScoresFactory()
{
    this.highScoresArray = NoHighScoresFactory.getInstance().NO_HIGH_SCORES;
}

this()
{
    this.jfields_LastFetchHighScoresFactory();
}
    

    static LastFetchHighScoresFactory getInstance()
    {
        if (LastFetchHighScoresFactory.instance is NullUtil.getInstance().NULL_OBJECT) {
            LastFetchHighScoresFactory.instance = new LastFetchHighScoresFactory();
        }
        return jcast!(LastFetchHighScoresFactory)(LastFetchHighScoresFactory.instance);
    }
}

