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
module org_allbinary_logic_io_AbFileInputStream;

import jall;
static import java_io_File;
static import java_io_FileInputStream;
static import java_io_FileNotFoundException;
static import org_allbinary_logic_io_file_AbFile;
static import org_allbinary_logic_io_file_AbFileNativeUtil;

class AbFileInputStream : java_io_FileInputStream.FileInputStream
{
    alias File = java_io_File.File;
    alias FileInputStream = java_io_FileInputStream.FileInputStream;
    alias JFileNotFoundException = java_io_FileNotFoundException.JFileNotFoundException;
    alias AbFile = org_allbinary_logic_io_file_AbFile.AbFile;
    alias AbFileNativeUtil = org_allbinary_logic_io_file_AbFileNativeUtil.AbFileNativeUtil;
    static if (__traits(hasMember, java_io_FileInputStream.FileInputStream, "createFromAbFile") && __traits(getOverloads, java_io_FileInputStream.FileInputStream, "createFromAbFile").length > 0) alias createFromAbFile = java_io_FileInputStream.FileInputStream.createFromAbFile;
    static if (__traits(hasMember, java_io_FileInputStream.FileInputStream, "createFromFile") && __traits(getOverloads, java_io_FileInputStream.FileInputStream, "createFromFile").length > 0) alias createFromFile = java_io_FileInputStream.FileInputStream.createFromFile;
    

    this(string name)
    {
        super(name);
    }
    

    static AbFileInputStream createFromAbFile(AbFile file)
    {
        return new AbFileInputStream(AbFileNativeUtil.get(file).getPath());
    }
    

    static AbFileInputStream createFromFile(File file)
    {
        return new AbFileInputStream(file.getPath());
    }
}

