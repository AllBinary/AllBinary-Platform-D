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
module org_allbinary_logic_string_tokens_Tokenizer;

import jall;
static import org_allbinary_TsUtil;
static import org_allbinary_logic_StdUtil;
static import org_allbinary_logic_string_StringUtil;
static import org_allbinary_util_ABHashtable;
static import org_allbinary_util_BasicArrayList;
static import org_allbinary_util_BasicArrayListD;

class Tokenizer : JObjectBase
{
    alias TsUtil = org_allbinary_TsUtil.TsUtil;
    alias StdUtil = org_allbinary_logic_StdUtil.StdUtil;
    alias StringUtil = org_allbinary_logic_string_StringUtil.StringUtil;
    alias ABHashtable = org_allbinary_util_ABHashtable.ABHashtable;
    alias BasicArrayList = org_allbinary_util_BasicArrayList.BasicArrayList;
    alias BasicArrayListD = org_allbinary_util_BasicArrayListD.BasicArrayListD;
    private string sep;
    private string endSep;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_Tokenizer()
{
    this.endSep = StringUtil.getInstance().EMPTY_STRING;
}
    

    this(string sep)
    {
        this.jfields_Tokenizer();
        if (TsUtil.getInstance().compareTo(sep, StringUtil.getInstance().EMPTY_STRING) == 0) {
            throw jthrowable(new JException("Sep provided is not valid"));
        }
        this.sep = sep;
    }
    

    void setSep(string sep)
    {
        this.sep = sep;
    }
    

    void setEndSep(string endSep)
    {
        this.endSep = endSep;
    }
    

    BasicArrayList getInsideSep(string string_)
    {
        BasicArrayList tokenList = new BasicArrayListD();
        int index = 0;
        int size = jlength(string_);
        while (index < size) {
            index = jstring_indexOf(string_, this.sep, index);
            if (index != -1) {
                int end = jstring_indexOf(string_, this.endSep, index + jlength(this.sep));
                if (end != -1) {
                    tokenList.add(jbox(jstring_substring(string_, index + jlength(this.sep), end - (jlength(this.endSep) - 1))));
                    index = end + jlength(this.endSep);
                } else {
                }
            } else {
                break;
            }
        }
        return tokenList;
    }
    

    BasicArrayList getTokensFromString(string string_, BasicArrayList tokenVector)
    {
        int index = 0;
        int end = 0;
        while (index < jlength(string_)) {
            end = jstring_indexOf(string_, this.sep, index);
            if (end != -1) {
                tokenVector.add(jbox(jstring_substring(string_, index, end)));
                index = end + jlength(this.sep);
            } else {
                tokenVector.add(jbox(jstring_substring(string_, index, jlength(string_))));
                break;
            }
        }
        return tokenVector;
    }
    

    ABHashtable getTokens(BasicArrayList stringVector)
    {
        ABHashtable tokenHashtable = StdUtil.getInstance().createHashtable();
        string string_ = StringUtil.getInstance().EMPTY_STRING;
        int end = 0;
        int size = stringVector.size();
        for (int index = 0; index < size; index++) {
            string_ = jstringOf(stringVector.objectArray[index]);
            end = jstring_indexOf(string_, this.sep);
            if (end >= 0) {
                tokenHashtable.put(jstring_substring(string_, 0, end), jstring_substring(string_, end + 1, jlength(string_)));
            }
        }
        return tokenHashtable;
    }
}

