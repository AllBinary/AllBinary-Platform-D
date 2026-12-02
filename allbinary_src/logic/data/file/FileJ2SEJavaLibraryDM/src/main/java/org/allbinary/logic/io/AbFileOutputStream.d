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
module org_allbinary_logic_io_AbFileOutputStream;

import jall;
static import java_io_FileNotFoundException;
static import java_io_FileOutputStream;
static import org_allbinary_logic_io_file_AbFile;

class AbFileOutputStream : java_io_FileOutputStream.FileOutputStream
{
    alias JFileNotFoundException = java_io_FileNotFoundException.JFileNotFoundException;
    alias FileOutputStream = java_io_FileOutputStream.FileOutputStream;
    alias AbFile = org_allbinary_logic_io_file_AbFile.AbFile;
    static if (__traits(hasMember, java_io_FileOutputStream.FileOutputStream, "createFromAbFile") && __traits(getOverloads, java_io_FileOutputStream.FileOutputStream, "createFromAbFile").length > 0) alias createFromAbFile = java_io_FileOutputStream.FileOutputStream.createFromAbFile;
    static if (__traits(hasMember, java_io_FileOutputStream.FileOutputStream, "createFromAbFileAppend") && __traits(getOverloads, java_io_FileOutputStream.FileOutputStream, "createFromAbFileAppend").length > 0) alias createFromAbFileAppend = java_io_FileOutputStream.FileOutputStream.createFromAbFileAppend;
    static if (__traits(hasMember, java_io_FileOutputStream.FileOutputStream, "createFromFilePath") && __traits(getOverloads, java_io_FileOutputStream.FileOutputStream, "createFromFilePath").length > 0) alias createFromFilePath = java_io_FileOutputStream.FileOutputStream.createFromFilePath;
    static if (__traits(hasMember, java_io_FileOutputStream.FileOutputStream, "createFromFilePathAppend") && __traits(getOverloads, java_io_FileOutputStream.FileOutputStream, "createFromFilePathAppend").length > 0) alias createFromFilePathAppend = java_io_FileOutputStream.FileOutputStream.createFromFilePathAppend;
    

    static AbFileOutputStream createFromAbFile(AbFile file)
    {
        return new AbFileOutputStream(file.getPath(), false);
    }
    

    static AbFileOutputStream createFromAbFileAppend(AbFile file, bool append)
    {
        return new AbFileOutputStream(file.getPath(), append);
    }
    

    static AbFileOutputStream createFromFilePath(string name)
    {
        return new AbFileOutputStream(name, false);
    }
    

    static AbFileOutputStream createFromFilePathAppend(string name, bool append)
    {
        return new AbFileOutputStream(name, append);
    }
    

    this(string name, bool append)
    {
        super(name, append);
    }
}

