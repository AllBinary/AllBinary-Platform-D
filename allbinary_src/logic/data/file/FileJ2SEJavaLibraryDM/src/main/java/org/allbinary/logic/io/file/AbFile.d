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
module org_allbinary_logic_io_file_AbFile;

import jall;
static import java_io_File;
static import java_io_FileFilter;
static import java_io_FilenameFilter;
static import java_io_IOException;
static import java_net_URI;
static import org_allbinary_TsUtil;
static import org_allbinary_logic_io_path_AbPath;
static import org_allbinary_logic_string_StringUtil;
static import org_allbinary_logic_io_file_AbFileInterface;

class AbFile : JObjectBase, org_allbinary_logic_io_file_AbFileInterface.AbFileInterface
{
    alias File = java_io_File.File;
    alias FileFilter = java_io_FileFilter.FileFilter;
    alias FilenameFilter = java_io_FilenameFilter.FilenameFilter;
    alias JIOException = java_io_IOException.JIOException;
    alias URI = java_net_URI.URI;
    alias TsUtil = org_allbinary_TsUtil.TsUtil;
    alias AbPath = org_allbinary_logic_io_path_AbPath.AbPath;
    alias StringUtil = org_allbinary_logic_string_StringUtil.StringUtil;
    alias AbFileInterface = org_allbinary_logic_io_file_AbFileInterface.AbFileInterface;
    private File file;
    private static __gshared AbFile jcell_NULL_FILE;
    static ref AbFile NULL_FILE() { jclinit(); return jcell_NULL_FILE; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_NULL_FILE = AbFile.createAbFileFromRawPath(StringUtil.getInstance().EMPTY_STRING);
}
    

    static AbFile createAbFileWithChild(AbFile file, string childPathName)
    {
        return new AbFile(new File(file.getFile(), childPathName));
    }
    

    static AbFile createAbFile(string filePath)
    {
        return new AbFile(new File(new AbPath(filePath, StringUtil.getInstance().EMPTY_STRING).toFileSystemString()));
    }
    

    static AbFile createAbFilePathAndName(string filePath, string fileName)
    {
        return new AbFile(new File(new AbPath(filePath, StringUtil.getInstance().EMPTY_STRING).toFileSystemString(), fileName));
    }
    

    static AbFile createAbFileFromAbPath(AbPath abPath)
    {
        return new AbFile(new File(abPath.toFileSystemString()));
    }
    

    static AbFile createAbFileFromRawPath(string filePath)
    {
        return new AbFile(new File(filePath));
    }
    

    this(File file)
    {
        this.file = file;
    }
    

    File getFile()
    {
        return this.file;
    }
    

    string getName()
    {
        return this.file.getName();
    }
    

    string getParent()
    {
        return this.file.getParent();
    }
    

    JObject getParentFile()
    {
        return jbox(this.file.getParentFile());
    }
    

    string getPath()
    {
        return this.file.getPath();
    }
    

    bool isAbsolute()
    {
        return this.file.isAbsolute();
    }
    

    string getAbsolutePath()
    {
        return this.file.getAbsolutePath();
    }
    

    JObject getAbsoluteFile()
    {
        return jbox(this.file.getAbsoluteFile());
    }
    

    string getCanonicalPath()
    {
        return this.file.getCanonicalPath();
    }
    

    JObject getCanonicalFile()
    {
        return jbox(this.file.getCanonicalFile());
    }
    

    URI toURI()
    {
        return this.file.toURI();
    }
    

    bool canRead()
    {
        return this.file.canRead();
    }
    

    bool canWrite()
    {
        return this.file.canWrite();
    }
    

    bool exists()
    {
        return this.file.exists();
    }
    

    bool isDirectory()
    {
        return this.file.isDirectory();
    }
    

    bool isFile()
    {
        return this.file.isFile();
    }
    

    bool isHidden()
    {
        return this.file.isHidden();
    }
    

    long lastModified()
    {
        return this.file.lastModified();
    }
    

    long length()
    {
        return cast(long) (this.file.length());
    }
    

    bool createNewFile()
    {
        return this.file.createNewFile();
    }
    

    bool delete_()
    {
        return this.file.delete_();
    }
    

    void deleteOnExit()
    {
        this.file.deleteOnExit();
    }
    

    string[] list()
    {
        return this.file.list();
    }
    

    string[] listWithFilter(FilenameFilter filter)
    {
        return this.file.list(filter);
    }
    

    JObject[] listFiles()
    {
        return jarrayOf!(JObject[])(this.file.listFiles());
    }
    

    JObject[] listFilesFileNameFilter(FilenameFilter filter)
    {
        return jarrayOf!(JObject[])(this.file.listFiles(filter));
    }
    

    JObject[] listFilesFileFilter(FileFilter filter)
    {
        return jarrayOf!(JObject[])(this.file.listFiles(filter));
    }
    

    bool mkdir()
    {
        return this.file.mkdir();
    }
    

    bool mkdirs()
    {
        return this.file.mkdirs();
    }
    

    bool renameTo(AbFile dest)
    {
        return this.file.renameTo(dest.getFile());
    }
    

    bool setLastModified(long time)
    {
        return this.file.setLastModified(time);
    }
    

    bool setReadOnly()
    {
        return this.file.setReadOnly();
    }
    

    bool setWritable(bool writable, bool ownerOnly)
    {
        return this.file.setExecutable(writable, ownerOnly);
    }
    

    bool setWritable(bool writable)
    {
        return this.file.setWritable(writable);
    }
    

    bool setReadable(bool readable, bool ownerOnly)
    {
        return this.file.setReadable(readable, ownerOnly);
    }
    

    bool setReadable(bool readable)
    {
        return this.file.setReadable(readable);
    }
    

    bool setExecutable(bool executable, bool ownerOnly)
    {
        return this.file.setExecutable(executable, ownerOnly);
    }
    

    bool setExecutable(bool executable)
    {
        return this.file.setExecutable(executable);
    }
    

    bool canExecute()
    {
        return this.file.canExecute();
    }
    

    long getTotalSpace()
    {
        return this.file.getTotalSpace();
    }
    

    long getFreeSpace()
    {
        return this.file.getFreeSpace();
    }
    

    long getUsableSpace()
    {
        return this.file.getUsableSpace();
    }
    

    int compareTo(File pathname)
    {
        return this.file.compareTo(pathname);
    }
    

    override bool equals(JObject obj)
    {
        return TsUtil.getInstance().equalsNotstring(this.file, obj);
    }
    

    override int hashCode()
    {
        return this.file.hashCode();
    }
    

    override string toString()
    {
        return jstr(this.file);
    }
}

