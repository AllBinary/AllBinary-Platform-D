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
module org_allbinary_logic_string_StringValidationUtil;

import jall;
static import org_allbinary_TsUtil;
static import org_allbinary_logic_string_StringUtil;

class StringValidationUtil : JObjectBase
{
    alias TsUtil = org_allbinary_TsUtil.TsUtil;
    alias StringUtil = org_allbinary_logic_string_StringUtil.StringUtil;
    private StringUtil stringUtil;
    private TsUtil tsUtil;
    private static __gshared StringValidationUtil jcell_instance;
    private static ref StringValidationUtil instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new StringValidationUtil();
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_StringValidationUtil()
{
    this.stringUtil = StringUtil.getInstance();
    this.tsUtil = TsUtil.getInstance();
}
    

    static StringValidationUtil getInstance()
    {
        return StringValidationUtil.instance;
    }
    

    this()
    {
        this.jfields_StringValidationUtil();
    }
    

    bool containsSpaces(string value)
    {
        if (jstring_indexOf(value, cast(wchar) ' ') >= 0) {
            return true;
        }
        return false;
    }
    

    bool isNumber(string value)
    {
        int numberOfDecimalPoints = 0;
        for (int index = 0; index < jlength(value); index++) {
            wchar digit = jstring_charAt(value, index);
            if (!this.isNumberFromChar(digit) && digit != cast(wchar) '.') {
                return false;
            }
            if (digit == cast(wchar) '.') {
                numberOfDecimalPoints++;
                if (numberOfDecimalPoints > 1) {
                    return false;
                }
            }
        }
        return true;
    }
    

    bool isNumberFromChar(wchar digit)
    {
        if (digit != cast(wchar) '0' && digit != cast(wchar) '1' && digit != cast(wchar) '2' && digit != cast(wchar) '3' && digit != cast(wchar) '4' && digit != cast(wchar) '5' && digit != cast(wchar) '6' && digit != cast(wchar) '7' && digit != cast(wchar) '8' && digit != cast(wchar) '9') {
            return false;
        }
        return true;
    }
    

    bool isValidRequired(string value, int min, int max)
    {
        if (jlength(value) < min || jlength(value) > max) {
            return false;
        }
        return true;
    }
    

    bool isValidRequiredNumber(string value, int min, int max)
    {
        if (this.isEmpty(value) || jlength(value) < min || jlength(value) > max) {
            return false;
        }
        if (!this.isNumber(value)) {
            return false;
        }
        return true;
    }
    

    bool isValidNotRequired(string value, int min, int max)
    {
        if (jlength(value) > 0) {
            if (jlength(value) < min || jlength(value) > max) {
                return false;
            }
        }
        return true;
    }
    

    bool isValidNotRequiredNumber(string value, int min, int max)
    {
        if (jlength(value) > 0) {
            if (this.tsUtil.compareTo(value, this.stringUtil.NULL_STRING) == 0 || jlength(value) < min || jlength(value) > max) {
                return false;
            }
            if (!this.isNumber(value)) {
                return false;
            }
        }
        return true;
    }
    

    bool isEmpty(string string_)
    {
        if (this.tsUtil.compareTo(string_, this.stringUtil.NULL_STRING) != 0 && this.tsUtil.compareTo(string_, this.stringUtil.EMPTY_STRING) != 0) {
            return false;
        } else {
            return true;
        }
        return false;
    }
}

