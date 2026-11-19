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
module org_allbinary_game_configuration_persistance_GameConfigurationPersistanceSingleton;

import jall;
static import org_allbinary_game_configuration_persistance_KeyValuePersistance;
static import org_allbinary_game_configuration_persistance_GamePersistanceStrings;

class GameConfigurationPersistanceSingleton : org_allbinary_game_configuration_persistance_KeyValuePersistance.KeyValuePersistance
{
    alias KeyValuePersistance = org_allbinary_game_configuration_persistance_KeyValuePersistance.KeyValuePersistance;
    alias GamePersistanceStrings = org_allbinary_game_configuration_persistance_GamePersistanceStrings.GamePersistanceStrings;
    private static __gshared GameConfigurationPersistanceSingleton jcell_GAME_PERSISTANCE;
    private static ref GameConfigurationPersistanceSingleton GAME_PERSISTANCE() { jclinit(); return jcell_GAME_PERSISTANCE; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_GAME_PERSISTANCE = new GameConfigurationPersistanceSingleton();
}
    

    static GameConfigurationPersistanceSingleton getInstance()
    {
        return GameConfigurationPersistanceSingleton.GAME_PERSISTANCE;
    }
    

    this()
    {
        super(GamePersistanceStrings.getInstance().SAVED_GAME_CONFIGURATION_RECORD_ID);
    }
}

