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
module org_allbinary_init_crypt_jcehelper_BasicCryptUtil;

import jall;
static import java_io_ByteArrayInputStream;
static import java_io_ByteArrayOutputStream;
static import java_io_InputStream;
static import org_allbinary_TsUtil;
static import org_allbinary_logic_communication_log_LogUtil;
static import org_allbinary_init_crypt_jcehelper_CryptInterface;

class BasicCryptUtil : JObjectBase
{
    alias ByteArrayInputStream = java_io_ByteArrayInputStream.ByteArrayInputStream;
    alias ByteArrayOutputStream = java_io_ByteArrayOutputStream.ByteArrayOutputStream;
    alias InputStream = java_io_InputStream.InputStream;
    alias TsUtil = org_allbinary_TsUtil.TsUtil;
    alias LogUtil = org_allbinary_logic_communication_log_LogUtil.LogUtil;
    alias CryptInterface = org_allbinary_init_crypt_jcehelper_CryptInterface.CryptInterface;
    LogUtil logUtil;
    private TsUtil tsUtil;
    private string XML_START = "<?xml";
    private static __gshared BasicCryptUtil jcell_instance;
    private static ref BasicCryptUtil instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new BasicCryptUtil();
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_BasicCryptUtil()
{
    this.logUtil = LogUtil.getInstance();
    this.tsUtil = TsUtil.getInstance();
}

this()
{
    this.jfields_BasicCryptUtil();
}
    

    static BasicCryptUtil getInstance()
    {
        return BasicCryptUtil.instance;
    }
    

    InputStream getDecryptedInputStream(InputStream inputStream, CryptInterface cryptInterface)
    {
        ByteArrayOutputStream buffer = new ByteArrayOutputStream();
        int ch;
        while (true) {
            ch = inputStream.read();
            if (ch == -1) {
                break;
            }
            buffer.write(ch);
        }
        byte[] decrypted = cryptInterface.decrypt(buffer.toByteArray());
        string decryptedString = JString.newString(decrypted);
        int index = jstring_indexOf(decryptedString, this.XML_START);
        if (index > 0) {
            decryptedString = jstring_substring(decryptedString, index);
        }
        return new ByteArrayInputStream(this.tsUtil.getByteArray(decryptedString));
    }
}

