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
module org_allbinary_logic_system_security_crypt_jcehelper_KeySpecFactory;

import jall;
static import java_security_spec_KeySpec;
static import javax_crypto_spec_DESKeySpec;
static import javax_crypto_spec_DESedeKeySpec;
static import org_allbinary_TsUtil;
static import org_allbinary_logic_communication_log_PreLogUtil;
static import org_allbinary_string_CommonStrings;

class KeySpecFactory : JObjectBase
{
    alias KeySpec = java_security_spec_KeySpec.KeySpec;
    alias DESKeySpec = javax_crypto_spec_DESKeySpec.DESKeySpec;
    alias DESedeKeySpec = javax_crypto_spec_DESedeKeySpec.DESedeKeySpec;
    alias TsUtil = org_allbinary_TsUtil.TsUtil;
    alias PreLogUtil = org_allbinary_logic_communication_log_PreLogUtil.PreLogUtil;
    alias CommonStrings = org_allbinary_string_CommonStrings.CommonStrings;
    string DES = "DES";
    string DESEDE = "DESede";
    string BLOWFISH = "Blowfish";
    private static __gshared KeySpecFactory jcell_instance;
    private static ref KeySpecFactory instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new KeySpecFactory();
}
    

    static KeySpecFactory getInstance_jstatic()
    {
        return KeySpecFactory.instance;
    }
    

    this()
    {
    }
    

    KeySpec getInstance(string algorithm, byte[] keyData)
    {
        try {
            TsUtil tsUtil = TsUtil.getInstance();
            if (tsUtil.compareTo(algorithm, this.DES) == 0) {
                return new DESKeySpec(keyData);
            } else if (tsUtil.compareTo(algorithm, this.DESEDE) == 0) {
                return new DESedeKeySpec(keyData);
            } else {
                throw jthrowable(new JRuntimeException());
            }
        } catch (JException e) {
            CommonStrings commonStrings = CommonStrings.getInstance();
            PreLogUtil.putOE(commonStrings.EXCEPTION, this, commonStrings.GET_INSTANCE, e);
            throw jthrowable(new JRuntimeException());
        }
        return null;
    }
}

