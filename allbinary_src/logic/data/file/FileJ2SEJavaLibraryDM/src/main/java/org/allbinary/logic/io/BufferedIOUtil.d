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
module org_allbinary_logic_io_BufferedIOUtil;

import jall;
static import java_io_BufferedReader;
static import java_io_BufferedWriter;
static import java_io_FileReader;
static import java_io_FileWriter;
static import org_allbinary_logic_io_file_AbFile;
static import org_allbinary_logic_io_file_AbFileNativeUtil;
static import org_allbinary_logic_string_StringUtil;

class BufferedIOUtil : JObjectBase
{
    alias BufferedReader = java_io_BufferedReader.BufferedReader;
    alias BufferedWriter = java_io_BufferedWriter.BufferedWriter;
    alias FileReader = java_io_FileReader.FileReader;
    alias FileWriter = java_io_FileWriter.FileWriter;
    alias AbFile = org_allbinary_logic_io_file_AbFile.AbFile;
    alias AbFileNativeUtil = org_allbinary_logic_io_file_AbFileNativeUtil.AbFileNativeUtil;
    alias StringUtil = org_allbinary_logic_string_StringUtil.StringUtil;
    

    static void copy(AbFile backupFile, AbFile backupFileBak)
    {
        string line = StringUtil.getInstance().EMPTY_STRING;
        BufferedWriter tmpOut = new BufferedWriter(new FileWriter(AbFileNativeUtil.get(backupFileBak)));
        BufferedReader tmpIn = new BufferedReader(new FileReader(AbFileNativeUtil.get(backupFile)));
        while (tmpIn.ready()) {
            line = tmpIn.readLine();
            tmpOut.write(line, 0, jlength(line));
            tmpOut.newLine();
        }
        tmpOut.flush();
    }
}

