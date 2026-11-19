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
module org_allbinary_data_resource_ResourceUtil;

import jall;
static import java_io_ByteArrayInputStream;
static import java_io_ByteArrayOutputStream;
static import java_io_FileInputStream;
static import java_io_InputStream;
static import org_allbinary_logic_communication_log_LogUtil;
static import org_allbinary_logic_io_StreamUtil;
static import org_allbinary_logic_string_StringMaker;
static import org_allbinary_logic_string_StringUtil;

//J2SE - PC
class ResourceUtil : JObjectBase
{
    alias ByteArrayInputStream = java_io_ByteArrayInputStream.ByteArrayInputStream;
    alias ByteArrayOutputStream = java_io_ByteArrayOutputStream.ByteArrayOutputStream;
    alias FileInputStream = java_io_FileInputStream.FileInputStream;
    alias InputStream = java_io_InputStream.InputStream;
    alias LogUtil = org_allbinary_logic_communication_log_LogUtil.LogUtil;
    alias StreamUtil = org_allbinary_logic_io_StreamUtil.StreamUtil;
    alias StringMaker = org_allbinary_logic_string_StringMaker.StringMaker;
    alias StringUtil = org_allbinary_logic_string_StringUtil.StringUtil;
    LogUtil logUtil;
    private string path;
    private string ext;
    private static __gshared ResourceUtil jcell_instance;
    private static ref ResourceUtil instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new ResourceUtil();
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_ResourceUtil()
{
    this.logUtil = LogUtil.getInstance();
    this.path = StringUtil.getInstance().EMPTY_STRING;
    this.ext = StringUtil.getInstance().EMPTY_STRING;
}
    

    static ResourceUtil getInstance()
    {
        return ResourceUtil.instance;
    }
    

    this()
    {
        this.jfields_ResourceUtil();
    }
    

    void setLoadingPaths(string path, string ext)
    {
        this.path = path;
        this.ext = ext;
    }
    

    void setClassLoader(ClassLoader classLoader)
    {
    }
    

    InputStream getResourceAsStream(string resource)
    {
        InputStream inputStream = this.getResourceAsStreamAtStart(resource, 2);
        if (inputStream is null) {
            inputStream = this.getResourceAsStreamAtStart(resource, 1);
            if (inputStream is null) {
                throw jthrowable(new JException(jstr(new StringMaker().append("Unable to obtain: ").append(resource))));
            }
        }
        return inputStream;
    }
    

    private InputStream getResourceAsStreamAtStart(string resource, int startIndex)
    {
        InputStream inputStream = new FileInputStream(jstr(new StringMaker().append(this.path).append(resource).append(this.ext)));
        if (inputStream !is null) {
            byte[] byteArray = new byte[](inputStream.available());
            StreamUtil.getInstance().getByteArray(inputStream, new ByteArrayOutputStream(), byteArray);
            return new ByteArrayInputStream(byteArray);
        }
        return inputStream;
    }
    

    void addResource(string resource, Integer value)
    {
    }
}

