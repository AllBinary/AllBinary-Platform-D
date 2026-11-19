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
module org_allbinary_game_score_Scoreable;

import jall;
static import org_allbinary_logic_math_SmallIntegerSingletonFactory;
static import org_allbinary_game_score_ScoreableInterface;

class Scoreable : JObjectBase, org_allbinary_game_score_ScoreableInterface.ScoreableInterface
{
    alias SmallIntegerSingletonFactory = org_allbinary_logic_math_SmallIntegerSingletonFactory.SmallIntegerSingletonFactory;
    alias ScoreableInterface = org_allbinary_game_score_ScoreableInterface.ScoreableInterface;
    private int points;
    private static __gshared Integer jcell_ID;
    static ref Integer ID() { jclinit(); return jcell_ID; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_ID = SmallIntegerSingletonFactory.getInstance().getAt(3);
}
    

    this(int points)
    {
        this.points = points;
    }
    

    void addPoints(int points)
    {
        this.points += points;
    }
    

    void removePoints(int points)
    {
        this.points -= points;
    }
    

    void setPoints(int points)
    {
        this.points = points;
    }
    

    int getPoints()
    {
        return this.points;
    }
}

