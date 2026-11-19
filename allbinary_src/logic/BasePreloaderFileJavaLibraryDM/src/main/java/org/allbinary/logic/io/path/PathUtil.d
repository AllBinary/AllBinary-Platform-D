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
module org_allbinary_logic_io_path_PathUtil;

import jall;
static import org_allbinary_logic_io_file_FilePathData;
static import org_allbinary_logic_string_StringUtil;
static import org_allbinary_logic_string_StringValidationUtil;
static import org_allbinary_logic_io_path_AbPathData;
static import org_allbinary_logic_io_path_AbFilePath;
static import org_allbinary_logic_io_path_AbPath;

//Used to correct user input for paths
class PathUtil : JObjectBase
{
    alias FilePathData = org_allbinary_logic_io_file_FilePathData.FilePathData;
    alias StringUtil = org_allbinary_logic_string_StringUtil.StringUtil;
    alias StringValidationUtil = org_allbinary_logic_string_StringValidationUtil.StringValidationUtil;
    alias AbPathData = org_allbinary_logic_io_path_AbPathData.AbPathData;
    alias AbFilePath = org_allbinary_logic_io_path_AbFilePath.AbFilePath;
    alias AbPath = org_allbinary_logic_io_path_AbPath.AbPath;
    private AbPathData abPathData;
    private FilePathData filePathData;
    private static __gshared PathUtil jcell_instance;
    private static ref PathUtil instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new PathUtil();
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_PathUtil()
{
    this.abPathData = AbPathData.getInstance();
    this.filePathData = FilePathData.getInstance();
}
    

    static PathUtil getInstance()
    {
        return PathUtil.instance;
    }
    

    this()
    {
        this.jfields_PathUtil();
    }
    

    string getExtensionWithAbFilePath(AbFilePath abFilePath)
    {
        return this.abPathData.getExtension(jstr(abFilePath));
    }
    

    string getExtensionWithAbPath(AbPath abPath)
    {
        return this.abPathData.getExtension(jstr(abPath));
    }
    

    string getWithoutExtensionWithAbFilePath(AbFilePath abFilePath)
    {
        return this.getWithoutExtension(jstr(abFilePath));
    }
    

    string getWithoutExtensionWithAbPath(AbPath abPath)
    {
        return this.getWithoutExtension(jstr(abPath));
    }
    

    string getWithoutExtension(string filePath)
    {
        int indexOfFileExtensionDelmiter = this.abPathData.getExtensionIndex(filePath);
        string pathWithoutExtension = filePath;
        if (indexOfFileExtensionDelmiter >= 0) {
            pathWithoutExtension = jstring_substring(filePath, 0, indexOfFileExtensionDelmiter);
        }
        return pathWithoutExtension;
    }
    

    bool isValid(string path)
    {
        if (this.isValidStart(path)) {
            if (this.isValidEnd(path)) {
                return true;
            }
        }
        return false;
    }
    

    private bool isValidStart(string path)
    {
        if (jstring_charAt(path, 0) == this.abPathData.SEPARATORCHAR || jstring_charAt(path, 0) == cast(wchar) '.') {
            return true;
        } else {
            return false;
        }
        return false;
    }
    

    private bool isValidEnd(string path)
    {
        StringValidationUtil stringValidationUtil = StringValidationUtil.getInstance();
        if (stringValidationUtil.isEmpty(path)) {
            return false;
        }
        if (jstring_charAt(path, jlength(path) - 1) == this.abPathData.SEPARATORCHAR) {
            return true;
        } else {
            return false;
        }
        return false;
    }
    

    string adjustStart(string path)
    {
        if (!this.isValidStart(path)) {
            path = this.abPathData.SEPARATOR ~ path;
        }
        return path;
    }
    

    string adjustEnd(string path)
    {
        if (!this.isValidEnd(path)) {
            path = path ~ this.abPathData.SEPARATOR;
        }
        return path;
    }
    

    string adjust(string path)
    {
        StringValidationUtil stringValidationUtil = StringValidationUtil.getInstance();
        if (stringValidationUtil.isEmpty(path)) {
            return this.abPathData.SEPARATOR;
        }
        if (jstring_indexOf(path, "\\") >= 0) {
            path = jstring_replace(path, cast(wchar) '\\', this.abPathData.SEPARATORCHAR);
        }
        return path;
    }
    

    AbPath removeNameFromPath(string path)
    {
        int endIndex = jstring_lastIndexOf(path, this.abPathData.SEPARATOR);
        if (endIndex < 0) {
            endIndex = jstring_lastIndexOf(path, this.filePathData.SEPARATORCHAR);
        }
        if (endIndex < 0) {
            return AbPath.createAbPath();
        }
        if (jlength(path) == endIndex + 1) {
            return this.removeNameFromPath(jstring_substring(path, 0, endIndex - 1));
        } else {
            string pathWithoutName = jstring_substring(path, 0, endIndex);
            return new AbPath(pathWithoutName, StringUtil.getInstance().EMPTY_STRING);
        }
        return null;
    }
}

