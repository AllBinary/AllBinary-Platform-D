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
module org_allbinary_logic_java_bool_BooleanUtil;

import jall;
static import org_allbinary_TsUtil;
static import org_allbinary_logic_string_StringMaker;
static import org_allbinary_logic_string_StringValidationUtil;
static import org_allbinary_logic_java_bool_BooleanFactory;

class BooleanUtil : JObjectBase
{
    alias TsUtil = org_allbinary_TsUtil.TsUtil;
    alias StringMaker = org_allbinary_logic_string_StringMaker.StringMaker;
    alias StringValidationUtil = org_allbinary_logic_string_StringValidationUtil.StringValidationUtil;
    alias BooleanFactory = org_allbinary_logic_java_bool_BooleanFactory.BooleanFactory;
    private TsUtil tsUtil;
    private static __gshared BooleanUtil jcell_instance;
    private static ref BooleanUtil instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new BooleanUtil();
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_BooleanUtil()
{
    this.tsUtil = TsUtil.getInstance();
}
    

    static BooleanUtil getInstance()
    {
        return BooleanUtil.instance;
    }
    

    this()
    {
        this.jfields_BooleanUtil();
    }
    

    bool getFromString(string booleanString)
    {
        StringValidationUtil stringValidationUtil = StringValidationUtil.getInstance();
        BooleanFactory booleanFactory = BooleanFactory.getInstance();
        if (stringValidationUtil.isEmpty(booleanString)) {
            return false;
        }
        string booleanStringLowerCase = jstring_toLowerCase(booleanString);
        if (this.tsUtil.compareTo(booleanStringLowerCase, booleanFactory.TRUE_STRING) == 0) {
            return true;
        } else if (this.tsUtil.compareTo(booleanStringLowerCase, booleanFactory.FALSE_STRING) == 0) {
            return false;
        } else {
            throw jthrowable(new JException("Invalid booleanString - Must be true or false"));
        }
        return false;
    }
    

    bool isStringBoolean(string booleanString)
    {
        BooleanFactory booleanFactory = BooleanFactory.getInstance();
        string booleanStringLowerCase = jstring_toLowerCase(booleanString);
        if (jstring_compareTo(booleanStringLowerCase, booleanFactory.TRUE_STRING) == 0 || jstring_compareTo(booleanStringLowerCase, booleanFactory.FALSE_STRING) == 0) {
            return true;
        }
        return false;
    }
    

    string toStringFromBooleanArray(bool[] booleanArray)
    {
        StringMaker stringMaker = new StringMaker();
        int size = cast(int) booleanArray.length;
        for (int index = 0; index < size; index++) {
            stringMaker.appendboolean(booleanArray[index]);
        }
        return jstr(stringMaker);
    }
}

