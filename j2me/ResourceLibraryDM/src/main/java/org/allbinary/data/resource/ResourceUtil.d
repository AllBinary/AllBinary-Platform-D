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
static import java_io_InputStream;
static import org_allbinary_logic_NullUtil;
static import org_allbinary_logic_communication_log_LogUtil;
static import org_allbinary_logic_string_StringMaker;
static import org_allbinary_string_CommonSeps;
static import org_allbinary_string_CommonStrings;

//J2SE - J2ME
class ResourceUtil : JObjectBase
{
    alias InputStream = java_io_InputStream.InputStream;
    alias NullUtil = org_allbinary_logic_NullUtil.NullUtil;
    alias LogUtil = org_allbinary_logic_communication_log_LogUtil.LogUtil;
    alias StringMaker = org_allbinary_logic_string_StringMaker.StringMaker;
    alias CommonSeps = org_allbinary_string_CommonSeps.CommonSeps;
    alias CommonStrings = org_allbinary_string_CommonStrings.CommonStrings;
    LogUtil logUtil;
    private static __gshared JObject jcell_classLoader;
    private static ref JObject classLoader() { jclinit(); return jcell_classLoader; }
    private static __gshared ResourceUtil jcell_instance;
    private static ref ResourceUtil instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_classLoader = NullUtil.getInstance().NULL_OBJECT;
    jcell_instance = new ResourceUtil();
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_ResourceUtil()
{
    this.logUtil = LogUtil.getInstance();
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
        this.logUtil.putF(CommonStrings.getInstance().NOT_IMPLEMENTED, this, "setLoadingPaths");
    }
    

    void setClassLoader(ClassLoader classLoader)
    {
        this.logUtil.putF(jstr(new StringMaker().append("Resource Loader: ").append(jclassName(classLoader))), this, "setClassLoader");
        ResourceUtil.classLoader = classLoader;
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
        CommonSeps commonSeps = CommonSeps.getInstance();
        int index = jstring_indexOf(resource, commonSeps.COLON);
        string resourcePath = jstring_substring(resource, index + startIndex);
        InputStream inputStream = jgetResourceAsStream(resourcePath);
        if (inputStream !is null) {
            return inputStream;
        }
        ClassLoader classLoader = jcast!(ClassLoader)(ResourceUtil.classLoader);
        inputStream = classLoader.getResourceAsStream(resourcePath);
        if (inputStream !is null) {
            return inputStream;
        }
        inputStream = Thread.currentThread().getContextClassLoader().getResourceAsStream(resourcePath);
        if (inputStream !is null) {
            return inputStream;
        }
        return inputStream;
    }
    

    void addResource(string resource, Integer value)
    {
    }
}

