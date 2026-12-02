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
module org_allbinary_game_score_NoScoreable;

import jall;
static import org_allbinary_game_score_Scoreable;

class NoScoreable : org_allbinary_game_score_Scoreable.Scoreable
{
    alias Scoreable = org_allbinary_game_score_Scoreable.Scoreable;
    private static __gshared NoScoreable jcell_SINGLETON;
    private static ref NoScoreable SINGLETON() { jclinit(); return jcell_SINGLETON; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_SINGLETON = new NoScoreable();
}
    static if (__traits(hasMember, org_allbinary_game_score_Scoreable.Scoreable, "addPoints") && __traits(getOverloads, org_allbinary_game_score_Scoreable.Scoreable, "addPoints").length > 0) alias addPoints = org_allbinary_game_score_Scoreable.Scoreable.addPoints;
    static if (__traits(hasMember, org_allbinary_game_score_Scoreable.Scoreable, "removePoints") && __traits(getOverloads, org_allbinary_game_score_Scoreable.Scoreable, "removePoints").length > 0) alias removePoints = org_allbinary_game_score_Scoreable.Scoreable.removePoints;
    

    static NoScoreable getInstance()
    {
        return NoScoreable.SINGLETON;
    }
    

    this()
    {
        super(0);
    }
    

    override void addPoints(int points)
    {
    }
    

    override void removePoints(int points)
    {
    }
}

