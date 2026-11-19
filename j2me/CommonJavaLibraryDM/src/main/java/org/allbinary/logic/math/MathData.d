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
module org_allbinary_logic_math_MathData;

import jall;
static import org_allbinary_string_CommonPhoneStrings;
static import org_allbinary_string_CommonSeps;

class MathData : JObjectBase
{
    alias CommonPhoneStrings = org_allbinary_string_CommonPhoneStrings.CommonPhoneStrings;
    alias CommonSeps = org_allbinary_string_CommonSeps.CommonSeps;
    string EQUALS;
    string PLUS = "+";
    string GREATER_THAN = ">";
    string MINUS;
    string DIVIDE;
    string MULTIPLY;
    private static __gshared MathData jcell_instance;
    private static ref MathData instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new MathData();
}
    

    static MathData getInstance()
    {
        return MathData.instance;
    }
    

    this()
    {
        CommonSeps commonSeps = CommonSeps.getInstance();
        this.EQUALS = commonSeps.EQUALS;
        this.MINUS = commonSeps.DASH;
        this.DIVIDE = commonSeps.FORWARD_SLASH;
        this.MULTIPLY = CommonPhoneStrings.getInstance().STAR;
    }
}

