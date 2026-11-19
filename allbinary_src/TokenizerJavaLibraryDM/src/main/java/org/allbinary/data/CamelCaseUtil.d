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
module org_allbinary_data_CamelCaseUtil;

import jall;
static import org_allbinary_logic_string_StringMaker;
static import org_allbinary_logic_string_StringValidationUtil;
static import org_allbinary_logic_string_tokens_Tokenizer;
static import org_allbinary_string_CommonSeps;
static import org_allbinary_util_BasicArrayList;
static import org_allbinary_util_BasicArrayListD;

class CamelCaseUtil : JObjectBase
{
    alias StringMaker = org_allbinary_logic_string_StringMaker.StringMaker;
    alias StringValidationUtil = org_allbinary_logic_string_StringValidationUtil.StringValidationUtil;
    alias Tokenizer = org_allbinary_logic_string_tokens_Tokenizer.Tokenizer;
    alias CommonSeps = org_allbinary_string_CommonSeps.CommonSeps;
    alias BasicArrayList = org_allbinary_util_BasicArrayList.BasicArrayList;
    alias BasicArrayListD = org_allbinary_util_BasicArrayListD.BasicArrayListD;
    private CommonSeps commonSeps;
    private static __gshared CamelCaseUtil jcell_instance;
    private static ref CamelCaseUtil instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new CamelCaseUtil();
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_CamelCaseUtil()
{
    this.commonSeps = CommonSeps.getInstance();
}

this()
{
    this.jfields_CamelCaseUtil();
}
    

    static CamelCaseUtil getInstance()
    {
        return CamelCaseUtil.instance;
    }
    

    string getAsCamelCase(string string_, StringMaker stringBuilder)
    {
        StringValidationUtil stringValidationUtil = StringValidationUtil.getInstance();
        stringBuilder.delete_(0, stringBuilder.length());
        BasicArrayList list = new BasicArrayListD();
        Tokenizer tokenizer = new Tokenizer(this.commonSeps.UNDERSCORE);
        tokenizer.getTokensFromString(string_, list);
        int size = list.size();
        string word;
        for (int i = 0; i < size; i++) {
            word = jstringOf(list.get(i));
            word = (stringValidationUtil.isEmpty(word) ? word : jstr(new StringMaker().appendchar(Character.toUpperCase(jstring_charAt(word, 0))).append(jstring_toLowerCase(jstring_substring(word, 1)))));
            stringBuilder.append(word);
        }
        return jstr(stringBuilder);
    }
}

