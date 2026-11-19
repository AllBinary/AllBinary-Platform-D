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
module org_allbinary_logic_system_security_crypt_jcehelper_BasicCrypt;

import jall;
static import org_allbinary_TsUtil;
static import org_allbinary_init_crypt_jcehelper_CryptInterface;
static import org_allbinary_logic_NullUtil;
static import org_allbinary_logic_communication_log_PreLogUtil;
static import org_allbinary_logic_java_byteutil_ByteUtil;
static import org_allbinary_string_CommonStrings;

class BasicCrypt : JObjectBase, org_allbinary_init_crypt_jcehelper_CryptInterface.CryptInterface
{
    alias TsUtil = org_allbinary_TsUtil.TsUtil;
    alias CryptInterface = org_allbinary_init_crypt_jcehelper_CryptInterface.CryptInterface;
    alias NullUtil = org_allbinary_logic_NullUtil.NullUtil;
    alias PreLogUtil = org_allbinary_logic_communication_log_PreLogUtil.PreLogUtil;
    alias ByteUtil = org_allbinary_logic_java_byteutil_ByteUtil.ByteUtil;
    alias CommonStrings = org_allbinary_string_CommonStrings.CommonStrings;
    private ByteUtil byteUtil;
    private byte[] key;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_BasicCrypt()
{
    this.byteUtil = ByteUtil.getInstance();
}
    

    this(string keyAsString)
    {
        this.jfields_BasicCrypt();
        byte[] key = NullUtil.getInstance().NULL_BYTE_ARRAY;
        try {
            key = TsUtil.getInstance().getByteArray(keyAsString);
        } catch (JException e) {
            CommonStrings commonStrings = CommonStrings.getInstance();
            PreLogUtil.putOE(commonStrings.EXCEPTION, this, "AbCrypt(alg,key)", e);
        }
        this.key = key;
    }
    

    byte[] encrypt(byte[] array)
    {
        try {
            return this.mutilate(array);
        } catch (JException e) {
            PreLogUtil.putOE("Encrypt Failed", this, "encrypt", e);
            return NullUtil.getInstance().NULL_BYTE_ARRAY;
        }
        return null;
    }
    

    byte[] decrypt(byte[] array)
    {
        try {
            return this.mutilate(array);
        } catch (JException e) {
            PreLogUtil.putOE("decrypt Failed", this, "decrypt", e);
            return NullUtil.getInstance().NULL_BYTE_ARRAY;
        }
        return null;
    }
    

    byte[] mutilate(byte[] array)
    {
        byte value;
        for (int index = 0; index < cast(int) this.key.length; index++) {
            value = this.key[index];
            array = this.byteUtil.xor(array, value);
        }
        return array;
    }
}

