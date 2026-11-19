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
module org_allbinary_string_CommonLabels;

import jall;

class CommonLabels : JObjectBase
{
    string WIDTH_LABEL = " Width: ";
    string HEIGHT_LABEL = " Height: ";
    string END_LABEL = "End: ";
    string TOTAL_LABEL = "Total: ";
    string INDEX_LABEL = "index: ";
    string START_LABEL = "Start: ";
    string COMMAND_LABEL = "Command: ";
    string NAME_LABEL = "Name: ";
    string START;
    string ELAPSED = " Elapsed: ";
    string CURRENT = " Current: ";
    string NEXT = "Next";
    string ITEM_LABEL = "Item: ";
    string RESULT_ = "Result: ";
    string COLON_SEP = ": ";
    private static __gshared CommonLabels jcell_instance;
    private static ref CommonLabels instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new CommonLabels();
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_CommonLabels()
{
    this.START = this.START_LABEL;
}

this()
{
    this.jfields_CommonLabels();
}
    

    static CommonLabels getInstance()
    {
        return CommonLabels.instance;
    }
}

