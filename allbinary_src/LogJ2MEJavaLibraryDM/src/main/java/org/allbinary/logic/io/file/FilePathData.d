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
module org_allbinary_logic_io_file_FilePathData;

import jall;

class FilePathData : JObjectBase
{
    wchar SEPARATORCHAR = cast(wchar) '\\';
    string PATH_START = "\\\\";
    private static __gshared FilePathData jcell_instance;
    private static ref FilePathData instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new FilePathData();
}
    

    static FilePathData getInstance()
    {
        return FilePathData.instance;
    }
    

    this()
    {
    }
}

