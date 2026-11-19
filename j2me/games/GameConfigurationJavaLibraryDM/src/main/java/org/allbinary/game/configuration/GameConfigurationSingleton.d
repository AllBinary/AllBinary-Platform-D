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
module org_allbinary_game_configuration_GameConfigurationSingleton;

import jall;
static import org_allbinary_logic_StdUtil;
static import org_allbinary_util_ABHashtable;
static import org_allbinary_util_BasicArrayList;
static import org_allbinary_util_BasicArrayListD;
static import org_allbinary_game_configuration_GameConfiguration;

class GameConfigurationSingleton : JObjectBase
{
    alias StdUtil = org_allbinary_logic_StdUtil.StdUtil;
    alias ABHashtable = org_allbinary_util_ABHashtable.ABHashtable;
    alias BasicArrayList = org_allbinary_util_BasicArrayList.BasicArrayList;
    alias BasicArrayListD = org_allbinary_util_BasicArrayListD.BasicArrayListD;
    alias GameConfiguration = org_allbinary_game_configuration_GameConfiguration.GameConfiguration;
    private BasicArrayList list;
    private ABHashtable hashtable;
    private static __gshared GameConfigurationSingleton jcell_SINGLETON;
    private static ref GameConfigurationSingleton SINGLETON() { jclinit(); return jcell_SINGLETON; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_SINGLETON = new GameConfigurationSingleton();
}
    

    static GameConfigurationSingleton getInstance()
    {
        return GameConfigurationSingleton.SINGLETON;
    }
    

    this()
    {
        this.list = new BasicArrayListD();
        this.hashtable = StdUtil.getInstance().createHashtable();
    }
    

    GameConfiguration getInstanceByName(string name)
    {
        return jcast!(GameConfiguration)(this.hashtable.get(name));
    }
    

    BasicArrayList getOptionsBasicArrayList()
    {
        return this.list;
    }
    

    void add(GameConfiguration gameConfiguration)
    {
        this.list.add(gameConfiguration);
    }
    

    ABHashtable getHashtable()
    {
        return this.hashtable;
    }
}

