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
module org_allbinary_logic_io_FileStreamFactory;

import jall;
static import org_allbinary_logic_NullUtil;
static import org_allbinary_logic_io_file_AbFile;
static import org_allbinary_logic_io_path_AbPath;
static import org_allbinary_logic_io_AbFileInputStream;
static import org_allbinary_logic_io_AbFileOutputStream;

class FileStreamFactory : JObjectBase
{
    alias NullUtil = org_allbinary_logic_NullUtil.NullUtil;
    alias AbFile = org_allbinary_logic_io_file_AbFile.AbFile;
    alias AbPath = org_allbinary_logic_io_path_AbPath.AbPath;
    alias AbFileInputStream = org_allbinary_logic_io_AbFileInputStream.AbFileInputStream;
    alias AbFileOutputStream = org_allbinary_logic_io_AbFileOutputStream.AbFileOutputStream;
    private static __gshared JObject jcell_SINGLETON;
    private static ref JObject SINGLETON() { jclinit(); return jcell_SINGLETON; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_SINGLETON = NullUtil.getInstance().NULL_OBJECT;
}
    

    static FileStreamFactory getInstance()
    {
        if (FileStreamFactory.SINGLETON is NullUtil.getInstance().NULL_OBJECT) {
            FileStreamFactory.SINGLETON = new FileStreamFactory();
        }
        return jcast!(FileStreamFactory)(FileStreamFactory.SINGLETON);
    }
    

    this()
    {
    }
    

    AbFileInputStream getFileInputStreamInstance(string path, string fileName)
    {
        AbPath FILEABPATH = new AbPath(path, fileName);
        AbFile file = AbFile.createAbFileFromAbPath(FILEABPATH);
        return AbFileInputStream.createFromAbFile(file);
    }
    

    AbFileOutputStream getFileOutputStreamInstance(string path, string fileName)
    {
        AbPath FILEABPATH = new AbPath(path, fileName);
        AbFile file = AbFile.createAbFileFromAbPath(FILEABPATH);
        if (file.exists()) {
            file.delete_();
            file.createNewFile();
        }
        return AbFileOutputStream.createFromAbFile(file);
    }
    

    void delete_(string path, string fileName)
    {
        AbPath FILEABPATH = new AbPath(path, fileName);
        AbFile file = AbFile.createAbFileFromAbPath(FILEABPATH);
        file.delete_();
    }
}

