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
module org_allbinary_logic_io_DataOutputStreamFactory;

import jall;
static import org_allbinary_logic_io_file_AbFile;
static import org_allbinary_logic_io_AbFileOutputStream;
static import org_allbinary_logic_io_AbDataOutputStream;
static import org_allbinary_logic_io_FileStreamFactory;

class DataOutputStreamFactory : JObjectBase
{
    alias AbFile = org_allbinary_logic_io_file_AbFile.AbFile;
    alias AbFileOutputStream = org_allbinary_logic_io_AbFileOutputStream.AbFileOutputStream;
    alias AbDataOutputStream = org_allbinary_logic_io_AbDataOutputStream.AbDataOutputStream;
    alias FileStreamFactory = org_allbinary_logic_io_FileStreamFactory.FileStreamFactory;
    private static __gshared DataOutputStreamFactory jcell_instance;
    private static ref DataOutputStreamFactory instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new DataOutputStreamFactory();
}
    

    static DataOutputStreamFactory getInstance_jstatic()
    {
        return DataOutputStreamFactory.instance;
    }
    

    AbDataOutputStream getInstanceForAbFile(AbFile file)
    {
        AbFileOutputStream idFileOutputStream = AbFileOutputStream.createFromAbFile(file);
        AbDataOutputStream idOutData = new AbDataOutputStream(idFileOutputStream);
        return idOutData;
    }
    

    AbDataOutputStream getInstance(string filePath, string fileName)
    {
        FileStreamFactory fileStreamFactory = FileStreamFactory.getInstance();
        AbFileOutputStream fileOutputStream = fileStreamFactory.getFileOutputStreamInstance(filePath, fileName);
        AbDataOutputStream idOutData = new AbDataOutputStream(fileOutputStream);
        return idOutData;
    }
}

