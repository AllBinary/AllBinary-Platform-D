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
module org_allbinary_thirdparty_store_ThirdPartyStore;

import jall;
static import org_allbinary_logic_system_security_licensing_AbeClientInformationInterface;

class ThirdPartyStore : JObjectBase
{
    alias AbeClientInformationInterface = org_allbinary_logic_system_security_licensing_AbeClientInformationInterface.AbeClientInformationInterface;
    private bool authorized;
    private string name;
    

    this(string name)
    {
        this.name = name;
    }
    

    void authorize(AbeClientInformationInterface clientInformationInterface)
    {
    }
    

    bool isAuthorized()
    {
        return this.authorized;
    }
    

    void setAuthorized(bool authorized)
    {
        this.authorized = authorized;
    }
    

    string getName()
    {
        return this.name;
    }
}

