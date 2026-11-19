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
module org_allbinary_logic_system_security_crypt_DatabaseEncoder;

import jall;
static import org_allbinary_logic_NullUtil;
static import org_allbinary_logic_communication_log_PreLogUtil;
static import org_allbinary_logic_string_StringMaker;
static import org_allbinary_logic_string_StringUtil;
static import org_allbinary_logic_string_tokens_Tokenizer;
static import org_allbinary_string_CommonSeps;
static import org_allbinary_string_CommonStrings;
static import org_allbinary_util_BasicArrayList;
static import org_allbinary_util_BasicArrayListD;

class DatabaseEncoder : JObjectBase
{
    alias NullUtil = org_allbinary_logic_NullUtil.NullUtil;
    alias PreLogUtil = org_allbinary_logic_communication_log_PreLogUtil.PreLogUtil;
    alias StringMaker = org_allbinary_logic_string_StringMaker.StringMaker;
    alias StringUtil = org_allbinary_logic_string_StringUtil.StringUtil;
    alias Tokenizer = org_allbinary_logic_string_tokens_Tokenizer.Tokenizer;
    alias CommonSeps = org_allbinary_string_CommonSeps.CommonSeps;
    alias CommonStrings = org_allbinary_string_CommonStrings.CommonStrings;
    alias BasicArrayList = org_allbinary_util_BasicArrayList.BasicArrayList;
    alias BasicArrayListD = org_allbinary_util_BasicArrayListD.BasicArrayListD;
    

    this()
    {
    }
    

    static string encode(byte[] value)
    {
        try {
            byte[] array = value;
            StringMaker stringBuffer = new StringMaker();
            for (int index = 0; index < cast(int) array.length; index++) {
                stringBuffer.append(jstr(new Byte(array[index])));
                if (index < cast(int) array.length - 1) {
                    stringBuffer.append(CommonSeps.getInstance().SPACE);
                }
            }
            return jstr(stringBuffer);
        } catch (JException e) {
            CommonStrings commonStrings = CommonStrings.getInstance();
            PreLogUtil.putOE(commonStrings.EXCEPTION, jbox("DatabaseEncoder"), "decode", e);
            return StringUtil.getInstance().EMPTY_STRING;
        }
        return null;
    }
    

    static byte[] decode(string value)
    {
        try {
            Tokenizer tokenizer = new Tokenizer(CommonSeps.getInstance().SPACE);
            BasicArrayList vector = tokenizer.getTokensFromString(value, new BasicArrayListD());
            int size = vector.size();
            byte[] decode = new byte[](size);
            string byteOfData;
            for (int index = 0; index < size; index++) {
                byteOfData = jstringOf(vector.objectArray[index]);
                decode[index] = Byte.parseByte(byteOfData);
            }
            return decode;
        } catch (JException e) {
            CommonStrings commonStrings = CommonStrings.getInstance();
            PreLogUtil.putSE(commonStrings.EXCEPTION, "DatabaseEncoder", "decode", e);
            return NullUtil.getInstance().NULL_BYTE_ARRAY;
        }
        return null;
    }
}

