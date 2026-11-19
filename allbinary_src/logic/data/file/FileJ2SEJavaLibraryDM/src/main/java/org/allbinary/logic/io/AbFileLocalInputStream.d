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
module org_allbinary_logic_io_AbFileLocalInputStream;

import jall;
static import java_io_FileNotFoundException;
static import org_allbinary_logic_io_file_AbFile;
static import org_allbinary_logic_io_file_AbFileNativeUtil;
static import org_allbinary_logic_io_AbFileInputStream;

class AbFileLocalInputStream : org_allbinary_logic_io_AbFileInputStream.AbFileInputStream
{
    alias JFileNotFoundException = java_io_FileNotFoundException.JFileNotFoundException;
    alias AbFile = org_allbinary_logic_io_file_AbFile.AbFile;
    alias AbFileNativeUtil = org_allbinary_logic_io_file_AbFileNativeUtil.AbFileNativeUtil;
    alias AbFileInputStream = org_allbinary_logic_io_AbFileInputStream.AbFileInputStream;
    

    this(AbFile file)
    {
        super(AbFileNativeUtil.get(file).getPath());
    }
}

