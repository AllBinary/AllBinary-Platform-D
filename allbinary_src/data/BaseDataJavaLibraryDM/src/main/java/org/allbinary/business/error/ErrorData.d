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
module org_allbinary_business_error_ErrorData;

import jall;

class ErrorData : JObjectBase
{
    string NAME = "ERROR_NAME";
    string TEXT = "ERROR_TEXT";
    private static __gshared ErrorData jcell_instance;
    private static ref ErrorData instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new ErrorData();
}
    

    static ErrorData getInstance()
    {
        return ErrorData.instance;
    }
    

    this()
    {
    }
}

