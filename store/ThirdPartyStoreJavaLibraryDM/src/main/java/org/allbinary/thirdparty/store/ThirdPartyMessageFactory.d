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
module org_allbinary_thirdparty_store_ThirdPartyMessageFactory;

import jall;

class ThirdPartyMessageFactory : JObjectBase
{
    string AUTHORIZED = "Authorized";
    string NOT_AUTHORIZED = "Not Authorized";
    string LINKAGE_ERROR = "Linkage Error";
    private static __gshared ThirdPartyMessageFactory jcell_instance;
    private static ref ThirdPartyMessageFactory instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new ThirdPartyMessageFactory();
}
    

    static ThirdPartyMessageFactory getInstance()
    {
        return ThirdPartyMessageFactory.instance;
    }
}

