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
module org_allbinary_game_GameInfoData;

import jall;

class GameInfoData : JObjectBase
{
    string GAME_TYPE = "GAME_TYPE";
    string GAME_MODE = "GAME_MODE";
    string PLAYER_TYPE = "PLAYER_TYPE";
    string HIGHEST_LEVEL = "HIGHEST_LEVEL";
    string CURRENT_LEVEL = "CURRENT_LEVEL";
    string SOFTWARE_INFORMATION = "SOFTWARE_INFORMATION";
    private static __gshared GameInfoData jcell_instance;
    private static ref GameInfoData instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new GameInfoData();
}
    

    static GameInfoData getInstance()
    {
        return GameInfoData.instance;
    }
    

    this()
    {
    }
}

