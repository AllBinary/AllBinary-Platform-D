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
module org_allbinary_logic_system_security_crypt_jcehelper_AbCrypt;

import jall;
static import java_security_Security;
static import java_security_spec_KeySpec;
static import javax_crypto_Cipher;
static import javax_crypto_SecretKey;
static import javax_crypto_SecretKeyFactory;
static import org_allbinary_TsUtil;
static import org_allbinary_init_crypt_jcehelper_CryptInterface;
static import org_allbinary_logic_NullUtil;
static import org_allbinary_logic_communication_log_PreLogUtil;
static import org_allbinary_string_CommonStrings;
static import org_bouncycastle_jce_provider_BouncyCastleProvider;
static import org_allbinary_logic_system_security_crypt_jcehelper_BaseSecretComposite;
static import org_allbinary_logic_system_security_crypt_jcehelper_KeySpecFactory;
static import org_allbinary_logic_system_security_crypt_jcehelper_SecretComposite;

class AbCrypt : JObjectBase, org_allbinary_init_crypt_jcehelper_CryptInterface.CryptInterface
{
    alias Security = java_security_Security.Security;
    alias KeySpec = java_security_spec_KeySpec.KeySpec;
    alias Cipher = javax_crypto_Cipher.Cipher;
    alias SecretKey = javax_crypto_SecretKey.SecretKey;
    alias SecretKeyFactory = javax_crypto_SecretKeyFactory.SecretKeyFactory;
    alias TsUtil = org_allbinary_TsUtil.TsUtil;
    alias CryptInterface = org_allbinary_init_crypt_jcehelper_CryptInterface.CryptInterface;
    alias NullUtil = org_allbinary_logic_NullUtil.NullUtil;
    alias PreLogUtil = org_allbinary_logic_communication_log_PreLogUtil.PreLogUtil;
    alias CommonStrings = org_allbinary_string_CommonStrings.CommonStrings;
    alias BouncyCastleProvider = org_bouncycastle_jce_provider_BouncyCastleProvider.BouncyCastleProvider;
    alias BaseSecretComposite = org_allbinary_logic_system_security_crypt_jcehelper_BaseSecretComposite.BaseSecretComposite;
    alias KeySpecFactory = org_allbinary_logic_system_security_crypt_jcehelper_KeySpecFactory.KeySpecFactory;
    alias SecretComposite = org_allbinary_logic_system_security_crypt_jcehelper_SecretComposite.SecretComposite;
    private TsUtil tsUtil;
    private BaseSecretComposite secretComposite;
    private string algorithm;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_AbCrypt()
{
    this.tsUtil = TsUtil.getInstance();
    this.secretComposite = BaseSecretComposite.NULL_SECRET_COMPOSITE;
}
    

    this(string algorithm)
    {
        this.jfields_AbCrypt();
        this.algorithm = algorithm;
    }
    

    void init_(string keyAsString)
    {
        CommonStrings commonStrings = CommonStrings.getInstance();
        try {
            try {
                Security.addProvider(new BouncyCastleProvider());
            } catch (JException e) {
                PreLogUtil.putOE(commonStrings.EXCEPTION, this, commonStrings.INIT, e);
            }
            byte[] key = this.tsUtil.getByteArray(keyAsString);
            KeySpec keySpec = KeySpecFactory.getInstance_jstatic().getInstance(this.algorithm, key);
            SecretKeyFactory keyFactory = SecretKeyFactory.getInstance(this.algorithm);
            SecretKey secretKey = keyFactory.generateSecret(keySpec);
            Cipher cipher = Cipher.getInstance(this.algorithm);
            this.secretComposite = new SecretComposite(secretKey, cipher, key);
        } catch (JException e) {
            PreLogUtil.putOE("init Failed", this, commonStrings.INIT, e);
        }
    }
    

    byte[] encrypt(byte[] array)
    {
        try {
            return this.secretComposite.encrypt(array);
        } catch (JException e) {
            PreLogUtil.putOE("Encrypt Failed", this, "encrypt", e);
            return NullUtil.getInstance().NULL_BYTE_ARRAY;
        }
        return null;
    }
    

    byte[] decrypt(byte[] array)
    {
        try {
            return this.secretComposite.decrypt(array);
        } catch (JException e) {
            PreLogUtil.putOE("decrypt Failed", this, "decrypt", e);
            return NullUtil.getInstance().NULL_BYTE_ARRAY;
        }
        return null;
    }
}

