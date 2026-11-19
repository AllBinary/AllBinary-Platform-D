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
module org_allbinary_logic_system_security_licensing_registration_RegistrationConfiguration;

import jall;
static import org_allbinary_logic_string_StringMaker;

class RegistrationConfiguration : JObjectBase
{
    alias StringMaker = org_allbinary_logic_string_StringMaker.StringMaker;
    private string registrationCode = "No Registration Code";
    string NAME = "registrationid";
    private static __gshared RegistrationConfiguration jcell_SINGLETON;
    private static ref RegistrationConfiguration SINGLETON() { jclinit(); return jcell_SINGLETON; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_SINGLETON = new RegistrationConfiguration();
}
    

    this()
    {
    }
    

    static RegistrationConfiguration getInstance()
    {
        return RegistrationConfiguration.SINGLETON;
    }
    

    private void read()
    {
    }
    

    void write()
    {
    }
    

    override string toString()
    {
        return jstr(new StringMaker().append("Registration Code: ").append(this.getRegistrationCode()));
    }
    

    void setRegistrationCode(string registrationCode)
    {
        this.registrationCode = registrationCode;
    }
    

    string getRegistrationCode()
    {
        return this.registrationCode;
    }
}

