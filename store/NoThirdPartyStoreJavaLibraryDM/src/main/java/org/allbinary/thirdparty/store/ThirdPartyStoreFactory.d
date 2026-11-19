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
module org_allbinary_thirdparty_store_ThirdPartyStoreFactory;

import jall;
static import org_allbinary_thirdparty_store_NoThirdPartyStore;
static import org_allbinary_thirdparty_store_ThirdPartyStore;

class ThirdPartyStoreFactory : JObjectBase
{
    alias NoThirdPartyStore = org_allbinary_thirdparty_store_NoThirdPartyStore.NoThirdPartyStore;
    alias ThirdPartyStore = org_allbinary_thirdparty_store_ThirdPartyStore.ThirdPartyStore;
    private static __gshared NoThirdPartyStore jcell_instance;
    private static ref NoThirdPartyStore instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new NoThirdPartyStore();
}
    

    static ThirdPartyStore getInstance()
    {
        return ThirdPartyStoreFactory.instance;
    }
    

    this()
    {
    }
}

