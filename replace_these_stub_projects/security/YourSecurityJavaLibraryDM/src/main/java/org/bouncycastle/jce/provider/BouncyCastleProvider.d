// Generated Code Do Not Modify
module org_bouncycastle_jce_provider_BouncyCastleProvider;

import jall;
static import java_security_Provider;

final class BouncyCastleProvider : java_security_Provider.Provider
{
    alias Provider = java_security_Provider.Provider;
    private static __gshared string jcell_info;
    private static ref string info() { jclinit(); return jcell_info; }
    private static __gshared string jcell_PROVIDER_NAME;
    static ref string PROVIDER_NAME() { jclinit(); return jcell_PROVIDER_NAME; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_info = "BouncyCastle Security Provider v1.41";
    jcell_PROVIDER_NAME = "BC";
}
    static if (__traits(hasMember, java_security_Provider.Provider, "setParameter") && __traits(getOverloads, java_security_Provider.Provider, "setParameter").length > 0) alias setParameter = java_security_Provider.Provider.setParameter;
    

    this()
    {
        super(BouncyCastleProvider.PROVIDER_NAME, 1.41, BouncyCastleProvider.info);
    }
    

    void setParameter(string parameterName, JObject parameter)
    {
    }
}

