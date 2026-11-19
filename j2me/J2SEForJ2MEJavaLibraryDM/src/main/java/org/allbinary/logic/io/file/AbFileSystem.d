/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2026 AllBinary 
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
module org_allbinary_logic_io_file_AbFileSystem;

import jall;
static import java_io_File;
static import java_io_FileInputStream;
static import java_io_InputStream;
static import org_allbinary_logic_NullUtil;
static import org_allbinary_logic_communication_log_LogUtil;
static import org_allbinary_logic_string_StringUtil;
static import org_allbinary_string_CommonStrings;

//J2SEForJ2ME
class AbFileSystem : JObjectBase
{
    alias File = java_io_File.File;
    alias FileInputStream = java_io_FileInputStream.FileInputStream;
    alias InputStream = java_io_InputStream.InputStream;
    alias NullUtil = org_allbinary_logic_NullUtil.NullUtil;
    alias LogUtil = org_allbinary_logic_communication_log_LogUtil.LogUtil;
    alias StringUtil = org_allbinary_logic_string_StringUtil.StringUtil;
    alias CommonStrings = org_allbinary_string_CommonStrings.CommonStrings;
    private LogUtil logUtil;
    private CommonStrings commonStrings;
    private static __gshared AbFileSystem jcell_instance;
    private static ref AbFileSystem instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new AbFileSystem();
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_AbFileSystem()
{
    this.logUtil = LogUtil.getInstance();
    this.commonStrings = CommonStrings.getInstance();
}

this()
{
    this.jfields_AbFileSystem();
}
    

    static AbFileSystem getInstance()
    {
        return AbFileSystem.instance;
    }
    

    bool isDirectoryOrFile(string path)
    {
        File file = new File(path);
        return file.isDirectory() || file.isFile();
    }
    

    bool isDirectory(string path)
    {
        return new File(path).isDirectory();
    }
    

    string[] getFilesAsStringArrayForPath(string currentDirPath)
    {
        File file = new File(currentDirPath);
        if (file.exists()) {
            return file.list();
        } else {
            return StringUtil.getInstance().getArrayInstance();
        }
        return null;
    }
    

    string readAsString(string fileName)
    {
        byte[] bytes = new byte[](1000000);
        return this.readAsString(fileName, bytes);
    }
    

    string readAsString(string fileName, byte[] bytes)
    {
        JObject closeable = NullUtil.getInstance().NULL_OBJECT;
        try {
            InputStream idFile = new FileInputStream(fileName);
            closeable = idFile;
            int size = idFile.read(bytes);
            if (size > 0) {
                return JString.newString(bytes, 0, size);
            }
        } catch (JException e) {
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "readAsString", e);
        } finally {
            this.close(closeable);
        }
        return StringUtil.getInstance().EMPTY_STRING;
    }
    

    bool close(JObject closeable)
    {
        try {
            if (closeable !is null) {
                InputStream inputStream = (jcast!(InputStream)(closeable));
                inputStream.close();
            }
            return true;
        } catch (JException e) {
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.CLOSE, e);
            return false;
        }
        return false;
    }
    

    static void main(string[] args)
    {
        bool isDirectory = AbFileSystem.getInstance().isDirectory("c:");
        System.out_println("isDirectory: " ~ jstr(isDirectory));
    }
}

