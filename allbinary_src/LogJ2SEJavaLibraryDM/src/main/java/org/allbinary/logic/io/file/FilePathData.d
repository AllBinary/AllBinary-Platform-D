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
static import java_io_File;

class FilePathData : JObjectBase
{
    alias File = java_io_File.File;
    wchar SEPARATORCHAR;
    string PATH_START;
    private static __gshared FilePathData jcell_instance;
    private static ref FilePathData instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new FilePathData();
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_FilePathData()
{
    this.SEPARATORCHAR = File.separatorChar;
    this.PATH_START = File.separator;
}
    

    static FilePathData getInstance()
    {
        return FilePathData.instance;
    }
    

    this()
    {
        this.jfields_FilePathData();
        if (File.separatorChar == cast(wchar) '\\') {
            this.PATH_START = File.separator ~ File.separator;
        }
    }
}

