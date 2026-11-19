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
module org_allbinary_game_configuration_GameSpeed;

import jall;
static import org_allbinary_game_configuration_GameConfigurationCentral;
static import org_allbinary_game_configuration_GameConfiguration;

class GameSpeed : JObjectBase
{
    alias GameConfigurationCentral = org_allbinary_game_configuration_GameConfigurationCentral.GameConfigurationCentral;
    alias GameConfiguration = org_allbinary_game_configuration_GameConfiguration.GameConfiguration;
    private static __gshared GameSpeed jcell_instance;
    private static ref GameSpeed instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new GameSpeed();
}
    

    final int getSpeed()
    {
        GameConfiguration speedGameConfiguration = GameConfigurationCentral.getInstance().SPEED;
        return (speedGameConfiguration.getMaxValue().intValue() - speedGameConfiguration.getValue().intValue() + 1);
    }
    

    final int getDelay()
    {
        GameConfiguration speedGameConfiguration = GameConfigurationCentral.getInstance().SPEED;
        return 19 * (speedGameConfiguration.getMaxValue().intValue() - speedGameConfiguration.getValue().intValue());
    }
    

    static GameSpeed getInstance()
    {
        return GameSpeed.instance;
    }
}

