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
module org_allbinary_logic_io_file_FileFactory;

import jall;
static import org_allbinary_logic_io_file_AbFile;

class FileFactory : JObjectBase
{
    alias AbFile = org_allbinary_logic_io_file_AbFile.AbFile;
    private static __gshared FileFactory jcell_instance;
    private static ref FileFactory instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new FileFactory();
}
    

    static FileFactory getInstance_jstatic()
    {
        return FileFactory.instance;
    }
    

    AbFile getInstance(string filePath)
    {
        return AbFile.createAbFileFromRawPath(filePath);
    }
    

    AbFile getInstance(AbFile file, string childFilePath)
    {
        return AbFile.createAbFileWithChild(file, childFilePath);
    }
    

    bool isFile(string path)
    {
        AbFile file = AbFile.createAbFile(path);
        if (file.exists()) {
            return true;
        } else {
            return false;
        }
        return false;
    }
}

