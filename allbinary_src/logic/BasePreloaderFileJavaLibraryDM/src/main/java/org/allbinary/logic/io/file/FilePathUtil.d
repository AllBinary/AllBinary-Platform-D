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
module org_allbinary_logic_io_file_FilePathUtil;

import jall;
static import org_allbinary_logic_io_path_AbPathData;
static import org_allbinary_logic_string_StringValidationUtil;
static import org_allbinary_logic_io_file_FilePathData;

//Used to correct user input for paths
class FilePathUtil : JObjectBase
{
    alias AbPathData = org_allbinary_logic_io_path_AbPathData.AbPathData;
    alias StringValidationUtil = org_allbinary_logic_string_StringValidationUtil.StringValidationUtil;
    alias FilePathData = org_allbinary_logic_io_file_FilePathData.FilePathData;
    

    this()
    {
    }
    

    static string adjust(string path)
    {
        AbPathData abPathData = AbPathData.getInstance();
        StringValidationUtil stringValidationUtil = StringValidationUtil.getInstance();
        FilePathData filePathData = FilePathData.getInstance();
        if (stringValidationUtil.isEmpty(path)) {
            return filePathData.PATH_START;
        }
        path = jstring_replace(path, abPathData.SEPARATORCHAR, filePathData.SEPARATORCHAR);
        return path;
    }
}

