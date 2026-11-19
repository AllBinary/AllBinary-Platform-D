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
module org_allbinary_logic_io_file_AbFileNativeUtil;

import jall;
static import java_io_File;
static import org_allbinary_logic_io_file_AbFile;

class AbFileNativeUtil : JObjectBase
{
    alias File = java_io_File.File;
    alias AbFile = org_allbinary_logic_io_file_AbFile.AbFile;
    

    static File get(AbFile file)
    {
        return file.getFile();
    }
}

