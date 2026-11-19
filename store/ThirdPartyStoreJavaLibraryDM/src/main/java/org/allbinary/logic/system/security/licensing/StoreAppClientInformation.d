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
module org_allbinary_logic_system_security_licensing_StoreAppClientInformation;

import jall;
static import org_allbinary_thirdparty_store_LongArrayIdentifierInterface;
static import org_allbinary_logic_system_security_licensing_AbeClientInformation;

class StoreAppClientInformation : org_allbinary_logic_system_security_licensing_AbeClientInformation.AbeClientInformation, org_allbinary_thirdparty_store_LongArrayIdentifierInterface.LongArrayIdentifierInterface
{
    alias LongArrayIdentifierInterface = org_allbinary_thirdparty_store_LongArrayIdentifierInterface.LongArrayIdentifierInterface;
    alias AbeClientInformation = org_allbinary_logic_system_security_licensing_AbeClientInformation.AbeClientInformation;
    private long[] longArrayIdentifier;
    

    this(string name, string version_, string specialName, string shortName, long[] longArrayIdentifier)
    {
        super(name, version_, specialName, shortName);
        this.longArrayIdentifier = longArrayIdentifier;
    }
    

    long[] getLongArrayIdentifier()
    {
        return this.longArrayIdentifier;
    }
}

