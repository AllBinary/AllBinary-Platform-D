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
module org_allbinary_string_CommonPhoneStrings;

import jall;

class CommonPhoneStrings : JObjectBase
{
    string UP = "UP";
    string DOWN = "DOWN";
    string LEFT = "LEFT";
    string RIGHT = "RIGHT";
    string ZERO = "0";
    string ONE = "1";
    string TWO = "2";
    string THREE = "3";
    string FOUR = "4";
    string FIVE = "5";
    string SIX = "6";
    string SEVEN = "7";
    string EIGHT = "8";
    string NINE = "9";
    string POUND = "#";
    string STAR = "*";
    string FIRE = "FIRE";
    private static __gshared CommonPhoneStrings jcell_instance;
    private static ref CommonPhoneStrings instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new CommonPhoneStrings();
}
    

    static CommonPhoneStrings getInstance()
    {
        return CommonPhoneStrings.instance;
    }
}

