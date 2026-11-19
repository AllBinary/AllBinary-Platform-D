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
module org_allbinary_game_configuration_persistance_GameDifficultyFactory;

import jall;

class GameDifficultyFactory : JObjectBase
{
    private int level = 0;
    private static __gshared GameDifficultyFactory jcell_instance;
    private static ref GameDifficultyFactory instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new GameDifficultyFactory();
}
    

    static GameDifficultyFactory getInstance()
    {
        return GameDifficultyFactory.instance;
    }
    

    void setLevel(int level)
    {
        this.level = level;
    }
    

    int getLevel()
    {
        return this.level;
    }
}

