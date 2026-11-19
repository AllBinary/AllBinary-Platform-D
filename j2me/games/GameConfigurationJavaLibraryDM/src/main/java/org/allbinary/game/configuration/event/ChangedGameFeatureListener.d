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
module org_allbinary_game_configuration_event_ChangedGameFeatureListener;

import jall;
static import org_allbinary_game_configuration_GameConfiguration;
static import org_allbinary_game_configuration_event_BaseChangedGameFeatureListener;

class ChangedGameFeatureListener : org_allbinary_game_configuration_event_BaseChangedGameFeatureListener.BaseChangedGameFeatureListener
{
    alias GameConfiguration = org_allbinary_game_configuration_GameConfiguration.GameConfiguration;
    alias BaseChangedGameFeatureListener = org_allbinary_game_configuration_event_BaseChangedGameFeatureListener.BaseChangedGameFeatureListener;
    private static __gshared ChangedGameFeatureListener jcell_gameFeatureListener;
    private static ref ChangedGameFeatureListener gameFeatureListener() { jclinit(); return jcell_gameFeatureListener; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_gameFeatureListener = new ChangedGameFeatureListener();
}
    

    static ChangedGameFeatureListener getInstance()
    {
        return ChangedGameFeatureListener.gameFeatureListener;
    }
    

    bool isChangedGameConfiguration(GameConfiguration gameConfiguration)
    {
        return this.list.contains(gameConfiguration);
    }
}

