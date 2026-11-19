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
module org_allbinary_logic_io_file_AbFileInterface;

import jall;
static import java_io_FilenameFilter;
static import java_io_IOException;
static import java_net_URI;

interface AbFileInterface : JObject
{
    alias FilenameFilter = java_io_FilenameFilter.FilenameFilter;
    alias JIOException = java_io_IOException.JIOException;
    alias URI = java_net_URI.URI;
    bool canRead();
    bool canWrite();
    bool createNewFile();
    bool delete_();
    void deleteOnExit();
    bool exists();
    string getAbsolutePath();
    string getCanonicalPath();
    string getParent();
    string getPath();
    bool isAbsolute();
    bool isDirectory();
    bool isFile();
    bool isHidden();
    long lastModified();
    long length();
    string[] list();
    string[] listWithFilter(FilenameFilter filter);
    bool mkdir();
    bool mkdirs();
    bool setLastModified(long time);
    bool setReadOnly();
    string toString();
    URI toURI();
}

