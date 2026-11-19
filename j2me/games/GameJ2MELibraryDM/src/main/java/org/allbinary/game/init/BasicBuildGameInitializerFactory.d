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
module org_allbinary_game_init_BasicBuildGameInitializerFactory;

import jall;
static import org_allbinary_game_init_GameInitializationInterfaceFactoryInterface;
static import org_allbinary_game_init_BaseGameInitialization;
static import org_allbinary_game_init_GameInitializationInterface;

class BasicBuildGameInitializerFactory : JObjectBase, org_allbinary_game_init_GameInitializationInterfaceFactoryInterface.GameInitializationInterfaceFactoryInterface
{
    alias GameInitializationInterfaceFactoryInterface = org_allbinary_game_init_GameInitializationInterfaceFactoryInterface.GameInitializationInterfaceFactoryInterface;
    alias BaseGameInitialization = org_allbinary_game_init_BaseGameInitialization.BaseGameInitialization;
    alias GameInitializationInterface = org_allbinary_game_init_GameInitializationInterface.GameInitializationInterface;
    private static __gshared BasicBuildGameInitializerFactory jcell_NULL_BASE_BUILD_GMAE_INITIALIZER_FACTORY;
    static ref BasicBuildGameInitializerFactory NULL_BASE_BUILD_GMAE_INITIALIZER_FACTORY() { jclinit(); return jcell_NULL_BASE_BUILD_GMAE_INITIALIZER_FACTORY; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_NULL_BASE_BUILD_GMAE_INITIALIZER_FACTORY = new BasicBuildGameInitializerFactory();
}
    

    GameInitializationInterface getInstance()
    {
        return BaseGameInitialization.NULL_BASE_GAME_INITIALIZATION;
    }
}

