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
module org_allbinary_logic_io_path_AbPathData;

import jall;
static import org_allbinary_string_CommonSeps;

class AbPathData : JObjectBase
{
    alias CommonSeps = org_allbinary_string_CommonSeps.CommonSeps;
    string EXTENSION_SEP;
    wchar SEPARATORCHAR = cast(wchar) '/';
    string SEPARATOR;
    private static __gshared AbPathData jcell_instance;
    private static ref AbPathData instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new AbPathData();
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_AbPathData()
{
    this.EXTENSION_SEP = CommonSeps.getInstance().PERIOD;
    this.SEPARATOR = CommonSeps.getInstance().FORWARD_SLASH;
}
    

    static AbPathData getInstance()
    {
        return AbPathData.instance;
    }
    

    this()
    {
        this.jfields_AbPathData();
    }
}

