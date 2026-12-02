/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2025 AllBinary 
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
module org_allbinary_logic_system_security_crypt_jcehelper_SecretComposite;

import jall;
static import javax_crypto_Cipher;
static import javax_crypto_SecretKey;
static import org_allbinary_logic_java_byteutil_ByteUtil;
static import org_allbinary_logic_system_security_crypt_jcehelper_BaseSecretComposite;

class SecretComposite : org_allbinary_logic_system_security_crypt_jcehelper_BaseSecretComposite.BaseSecretComposite
{
    alias Cipher = javax_crypto_Cipher.Cipher;
    alias SecretKey = javax_crypto_SecretKey.SecretKey;
    alias ByteUtil = org_allbinary_logic_java_byteutil_ByteUtil.ByteUtil;
    alias BaseSecretComposite = org_allbinary_logic_system_security_crypt_jcehelper_BaseSecretComposite.BaseSecretComposite;
    private ByteUtil byteUtil;
    private Cipher cipher;
    private SecretKey secretKey;
    private byte[] key;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_SecretComposite()
{
    this.byteUtil = ByteUtil.getInstance();
}
    static if (__traits(hasMember, org_allbinary_logic_system_security_crypt_jcehelper_BaseSecretComposite.BaseSecretComposite, "encrypt") && __traits(getOverloads, org_allbinary_logic_system_security_crypt_jcehelper_BaseSecretComposite.BaseSecretComposite, "encrypt").length > 0) alias encrypt = org_allbinary_logic_system_security_crypt_jcehelper_BaseSecretComposite.BaseSecretComposite.encrypt;
    static if (__traits(hasMember, org_allbinary_logic_system_security_crypt_jcehelper_BaseSecretComposite.BaseSecretComposite, "decrypt") && __traits(getOverloads, org_allbinary_logic_system_security_crypt_jcehelper_BaseSecretComposite.BaseSecretComposite, "decrypt").length > 0) alias decrypt = org_allbinary_logic_system_security_crypt_jcehelper_BaseSecretComposite.BaseSecretComposite.decrypt;
    

    this(SecretKey secretKey, Cipher cipher, byte[] key)
    {
        this.jfields_SecretComposite();
        this.secretKey = secretKey;
        this.cipher = cipher;
        this.key = key;
    }
    

    override byte[] encrypt(byte[] array)
    {
        array = this.mutilate(array);
        this.cipher.init_(Cipher.ENCRYPT_MODE, this.secretKey);
        return this.cipher.doFinal(array);
    }
    

    override byte[] decrypt(byte[] array)
    {
        this.cipher.init_(Cipher.DECRYPT_MODE, this.secretKey);
        return this.mutilate(this.cipher.doFinal(array));
    }
    

    private byte[] mutilate(byte[] array)
    {
        for (int index = 0; index < cast(int) this.key.length; index++) {
            byte value = this.key[index];
            if (cast(int) (value) < 8 && cast(int) (value) > 0) {
                array = this.byteUtil.xorByte(array, cast(int) (value));
            }
        }
        return array;
    }
}

