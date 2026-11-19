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
module org_allbinary_game_midlet_LicenseLoadingTypeFactory;

import jall;
static import org_allbinary_game_midlet_LicenseLoadingType;

class LicenseLoadingTypeFactory : JObjectBase
{
    alias LicenseLoadingType = org_allbinary_game_midlet_LicenseLoadingType.LicenseLoadingType;
    LicenseLoadingType INITIAL_LOADING;
    LicenseLoadingType GAME_START;
    LicenseLoadingType LOGIN;
    LicenseLoadingType OTHER;
    private static __gshared LicenseLoadingTypeFactory jcell_instance;
    private static ref LicenseLoadingTypeFactory instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new LicenseLoadingTypeFactory();
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_LicenseLoadingTypeFactory()
{
    this.INITIAL_LOADING = new LicenseLoadingType("Initial Loading");
    this.GAME_START = new LicenseLoadingType("Game Start");
    this.LOGIN = new LicenseLoadingType("Login");
    this.OTHER = new LicenseLoadingType("Other/Usually The First Non Demo Level");
}

this()
{
    this.jfields_LicenseLoadingTypeFactory();
}
    

    static LicenseLoadingTypeFactory getIntance()
    {
        return LicenseLoadingTypeFactory.instance;
    }
}

