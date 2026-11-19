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
module org_allbinary_logic_io_path_AbPathData;

import jall;
static import org_allbinary_logic_io_file_FilePathData;
static import org_allbinary_logic_string_StringUtil;
static import org_allbinary_string_CommonSeps;

class AbPathData : JObjectBase
{
    alias FilePathData = org_allbinary_logic_io_file_FilePathData.FilePathData;
    alias StringUtil = org_allbinary_logic_string_StringUtil.StringUtil;
    alias CommonSeps = org_allbinary_string_CommonSeps.CommonSeps;
    string EXTENSION_SEP;
    wchar SEPARATORCHAR = cast(wchar) '/';
    string SEPARATOR;
    private static __gshared AbPathData jcell_instance;
    private static ref AbPathData instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new AbPathData();
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_AbPathData()
{
    this.EXTENSION_SEP = CommonSeps.getInstance().PERIOD;
    this.SEPARATOR = CommonSeps.getInstance().FORWARD_SLASH;
}
    

    static AbPathData getInstance()
    {
        return AbPathData.instance;
    }
    

    this()
    {
        this.jfields_AbPathData();
    }
    

    int getExtensionIndex(string filePath)
    {
        int indexOfFileExtensionDelmiter = jstring_lastIndexOf(filePath, this.EXTENSION_SEP);
        int indexOfLatDelimiter = jstring_lastIndexOf(filePath, this.SEPARATORCHAR);
        if (indexOfFileExtensionDelmiter < 0) {
            return -1;
        }
        if (indexOfFileExtensionDelmiter < indexOfLatDelimiter) {
            return -1;
        }
        return indexOfFileExtensionDelmiter;
    }
    

    string getExtensionWithDot(string filePath)
    {
        int indexOfFileExtensionDelmiter = this.getExtensionIndex(filePath);
        string extension = StringUtil.getInstance().EMPTY_STRING;
        if (indexOfFileExtensionDelmiter >= 0) {
            extension = jstring_substring(filePath, indexOfFileExtensionDelmiter);
        }
        return extension;
    }
    

    string getExtension(string filePath)
    {
        int indexOfFileExtensionDelmiter = this.getExtensionIndex(filePath);
        string extension = StringUtil.getInstance().EMPTY_STRING;
        if (indexOfFileExtensionDelmiter >= 0) {
            extension = jstring_substring(filePath, indexOfFileExtensionDelmiter + 1);
        }
        return extension;
    }
    

    string getNameFromPath(string path)
    {
        int endIndex = jstring_lastIndexOf(path, this.SEPARATORCHAR);
        if (endIndex < 0) {
            endIndex = jstring_lastIndexOf(path, FilePathData.getInstance().SEPARATORCHAR);
        }
        if (endIndex < 0) {
            return path;
        }
        if (jlength(path) == endIndex + 1) {
            string categoryName = jstring_substring(path, 0, endIndex);
            return this.getNameFromPath(categoryName);
        } else {
            string categoryName = jstring_substring(path, endIndex + 1);
            return categoryName;
        }
        return null;
    }
    

    string removeNameFromPath(string path)
    {
        int endIndex = jstring_lastIndexOf(path, this.SEPARATORCHAR);
        if (endIndex < 0) {
            endIndex = jstring_lastIndexOf(path, FilePathData.getInstance().SEPARATORCHAR);
        }
        if (endIndex < 0) {
            return StringUtil.getInstance().EMPTY_STRING;
        }
        if (jlength(path) == endIndex + 1) {
            return this.removeNameFromPath(jstring_substring(path, 0, endIndex - 1));
        } else {
            string pathWithoutName = jstring_substring(path, 0, endIndex);
            return pathWithoutName;
        }
        return null;
    }
}

