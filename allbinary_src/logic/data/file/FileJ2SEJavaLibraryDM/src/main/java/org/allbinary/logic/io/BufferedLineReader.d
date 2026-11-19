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
module org_allbinary_logic_io_BufferedLineReader;

import jall;
static import java_io_BufferedReader;
static import java_io_FileReader;
static import org_allbinary_logic_io_file_AbFile;
static import org_allbinary_logic_io_file_AbFileNativeUtil;

class BufferedLineReader : JObjectBase
{
    alias BufferedReader = java_io_BufferedReader.BufferedReader;
    alias FileReader = java_io_FileReader.FileReader;
    alias AbFile = org_allbinary_logic_io_file_AbFile.AbFile;
    alias AbFileNativeUtil = org_allbinary_logic_io_file_AbFileNativeUtil.AbFileNativeUtil;
    private BufferedReader tmpIn;
    

    this(AbFile file)
    {
        this.tmpIn = new BufferedReader(new FileReader(AbFileNativeUtil.get(file)));
    }
    

    void readUpToLines(long readAheadIndex)
    {
    }
    

    string readLine()
    {
        return this.tmpIn.readLine();
    }
    

    bool ready()
    {
        return this.tmpIn.ready();
    }
    

    long getSize()
    {
        return 0L;
    }
    

    int getCurrent()
    {
        return 0;
    }
}

