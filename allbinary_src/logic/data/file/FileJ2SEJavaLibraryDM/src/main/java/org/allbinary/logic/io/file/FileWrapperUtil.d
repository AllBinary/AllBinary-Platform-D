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
module org_allbinary_logic_io_file_FileWrapperUtil;

import jall;
static import java_io_File;
static import org_allbinary_logic_communication_log_PreLogUtil;
static import org_allbinary_logic_io_file_AbFile;

class FileWrapperUtil : JObjectBase
{
    alias File = java_io_File.File;
    alias PreLogUtil = org_allbinary_logic_communication_log_PreLogUtil.PreLogUtil;
    alias AbFile = org_allbinary_logic_io_file_AbFile.AbFile;
    

    static AbFile[] wrapFiles(JObject[] files)
    {
        try {
            AbFile[] abFileArray = new AbFile[](cast(int) files.length);
            for (int index = cast(int) files.length - 1; index >= 0; index--) {
                abFileArray[index] = new AbFile(jcast!(File)(files[index]));
            }
            return abFileArray;
        } catch (JException e) {
            PreLogUtil.putSE("Exception Wrapping Files", "FileWrapperUtil", "wrapFiles", e);
            return new AbFile[](0);
        }
        return null;
    }
    

    static AbFile wrapFile(File file)
    {
        try {
            return new AbFile(file);
        } catch (JException e) {
            PreLogUtil.putSE("Exception Wrapping File", "FileWrapperUtil", "wrapFile", e);
            return AbFile.NULL_FILE;
        }
        return null;
    }
}

