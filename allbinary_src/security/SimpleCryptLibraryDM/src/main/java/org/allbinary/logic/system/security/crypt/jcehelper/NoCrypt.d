/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2022 AllBinary 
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
module org_allbinary_logic_system_security_crypt_jcehelper_NoCrypt;

import jall;
static import org_allbinary_init_crypt_jcehelper_CryptInterface;

class NoCrypt : JObjectBase, org_allbinary_init_crypt_jcehelper_CryptInterface.CryptInterface
{
    alias CryptInterface = org_allbinary_init_crypt_jcehelper_CryptInterface.CryptInterface;
    

    byte[] encrypt(byte[] array)
    {
        return array;
    }
    

    byte[] decrypt(byte[] array)
    {
        return array;
    }
}

