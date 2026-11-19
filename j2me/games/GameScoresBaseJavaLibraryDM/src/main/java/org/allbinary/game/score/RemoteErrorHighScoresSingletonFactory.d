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
module org_allbinary_game_score_RemoteErrorHighScoresSingletonFactory;

import jall;
static import org_allbinary_string_CommonStrings;
static import org_allbinary_game_score_HighScores;

class RemoteErrorHighScoresSingletonFactory : JObjectBase
{
    alias CommonStrings = org_allbinary_string_CommonStrings.CommonStrings;
    alias HighScores = org_allbinary_game_score_HighScores.HighScores;
    private static __gshared HighScores jcell_SINGLETON;
    private static ref HighScores SINGLETON() { jclinit(); return jcell_SINGLETON; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_SINGLETON = new HighScores(CommonStrings.getInstance().LOADING, "Remote High Scores Did Not Load", CommonStrings.getInstance().PERIODS);
}
    

    static HighScores getInstance()
    {
        return RemoteErrorHighScoresSingletonFactory.SINGLETON;
    }
}

