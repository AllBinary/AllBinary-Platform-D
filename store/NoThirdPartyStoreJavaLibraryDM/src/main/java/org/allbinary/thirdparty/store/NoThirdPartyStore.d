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
module org_allbinary_thirdparty_store_NoThirdPartyStore;

import jall;
static import org_allbinary_logic_string_StringUtil;
static import org_allbinary_logic_system_security_licensing_AbeClientInformationInterface;
static import org_allbinary_thirdparty_store_ThirdPartyStore;

class NoThirdPartyStore : org_allbinary_thirdparty_store_ThirdPartyStore.ThirdPartyStore
{
    alias StringUtil = org_allbinary_logic_string_StringUtil.StringUtil;
    alias AbeClientInformationInterface = org_allbinary_logic_system_security_licensing_AbeClientInformationInterface.AbeClientInformationInterface;
    alias ThirdPartyStore = org_allbinary_thirdparty_store_ThirdPartyStore.ThirdPartyStore;
    static if (__traits(hasMember, org_allbinary_thirdparty_store_ThirdPartyStore.ThirdPartyStore, "authorize") && __traits(getOverloads, org_allbinary_thirdparty_store_ThirdPartyStore.ThirdPartyStore, "authorize").length > 0) alias authorize = org_allbinary_thirdparty_store_ThirdPartyStore.ThirdPartyStore.authorize;
    

    this()
    {
        super(StringUtil.getInstance().EMPTY_STRING);
    }
    

    override void authorize(AbeClientInformationInterface clientInformationInterface)
    {
        this.setAuthorized(true);
    }
}

