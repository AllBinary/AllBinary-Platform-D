/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2025 AllBinary 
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
module org_allbinary_game_configuration_persistance_GamePersistanceStrings;

import jall;

class GamePersistanceStrings : JObjectBase
{
    string SAVED_GAME_RECORD_ID = "_SG";
    string SAVED_GAME_CONFIGURATION_RECORD_ID = "_SGC";
    string DEFAULT_INPUT_MAPPING_RECORD_ID = "_DIM";
    string SAVED_INPUT_CONFIGURATION_RECORD_ID = "_SIC";
    private static __gshared GamePersistanceStrings jcell_instance;
    private static ref GamePersistanceStrings instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new GamePersistanceStrings();
}
    

    static GamePersistanceStrings getInstance()
    {
        return GamePersistanceStrings.instance;
    }
}

