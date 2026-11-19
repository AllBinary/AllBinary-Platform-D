/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2025 AllBinary 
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
module org_allbinary_logic_io_path_AbPathUtil;

import jall;
static import org_allbinary_logic_io_path_AbPath;

class AbPathUtil : JObjectBase
{
    alias AbPath = org_allbinary_logic_io_path_AbPath.AbPath;
    AbPath NO_ABPATH;
    private static __gshared AbPathUtil jcell_instance;
    private static ref AbPathUtil instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new AbPathUtil();
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_AbPathUtil()
{
    this.NO_ABPATH = AbPath.createAbPath();
}

this()
{
    this.jfields_AbPathUtil();
}
    

    static AbPathUtil getInstance()
    {
        return AbPathUtil.instance;
    }
}

