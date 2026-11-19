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
static import org_allbinary_logic_communication_log_LogUtil;
static import org_allbinary_logic_string_StringMaker;
static import org_allbinary_string_CommonSeps;
static import org_allbinary_string_CommonStrings;

//J2ME
class ResourceUtil : JObjectBase
{
    alias InputStream = java_io_InputStream.InputStream;
    alias LogUtil = org_allbinary_logic_communication_log_LogUtil.LogUtil;
    alias StringMaker = org_allbinary_logic_string_StringMaker.StringMaker;
    alias CommonSeps = org_allbinary_string_CommonSeps.CommonSeps;
    alias CommonStrings = org_allbinary_string_CommonStrings.CommonStrings;
    LogUtil logUtil;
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
    

    InputStream getResourceAsStream(string resource)
    {
        InputStream inputStream = jgetResourceAsStream(resource);
        if (inputStream is null) {
            inputStream = this.getResourceAsStreamAtStart(resource, 2);
            if (inputStream is null) {
                inputStream = this.getResourceAsStreamAtStart(resource, 1);
                if (inputStream is null) {
                    StringMaker stringMaker = new StringMaker();
                    int index = jstring_lastIndexOf(resource, cast(wchar) '/');
                    string resourcePath = jstring_substring(resource, index + 1);
                    inputStream = jgetResourceAsStream(resourcePath);
                    if (inputStream is null) {
                        resourcePath = jstring_substring(resource, index);
                        inputStream = jgetResourceAsStream(resourcePath);
                        if (inputStream is null) {
                            string RES = "res";
                            resourcePath = jstr(stringMaker.append(RES).append(jstring_substring(resource, index)));
                            inputStream = jgetResourceAsStream(resourcePath);
                            if (inputStream is null) {
                                stringMaker.delete_(0, stringMaker.length());
                                resourcePath = jstr(stringMaker.append("/").append(RES).append(jstring_substring(resource, index)));
                                inputStream = jgetResourceAsStream(resourcePath);
                                string COLON = CommonSeps.getInstance().COLON;
                                if (inputStream is null) {
                                    stringMaker.delete_(0, stringMaker.length());
                                    resourcePath = jstr(stringMaker.append(RES).append(COLON).append(jstring_substring(resource, index)));
                                    inputStream = jgetResourceAsStream(resourcePath);
                                    if (inputStream is null) {
                                        stringMaker.delete_(0, stringMaker.length());
                                        resourcePath = jstr(stringMaker.append(RES).append(COLON).append(jstring_substring(resource, index + 1)));
                                        inputStream = jgetResourceAsStream(resourcePath);
                                        if (inputStream is null) {
                                            string RESOURCE_STRING = "resource";
                                            stringMaker.delete_(0, stringMaker.length());
                                            resourcePath = jstr(stringMaker.append(RESOURCE_STRING).append(COLON).append(jstring_substring(resource, index)));
                                            inputStream = jgetResourceAsStream(resourcePath);
                                            if (inputStream is null) {
                                                stringMaker.delete_(0, stringMaker.length());
                                                resourcePath = jstr(stringMaker.append(RESOURCE_STRING).append(COLON).append(jstring_substring(resource, index + 1)));
                                                inputStream = jgetResourceAsStream(resourcePath);
                                                if (inputStream is null) {
                                                    stringMaker.delete_(0, stringMaker.length());
                                                    throw jthrowable(new JException(jstr(stringMaker.append("Unable to obtain: ").append(resource))));
                                                }
                                            }
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        return inputStream;
    }
    

    private InputStream getResourceAsStreamAtStart(string resource, int startIndex)
    {
        StringMaker stringMaker = new StringMaker();
        int index = jstring_indexOf(resource, CommonSeps.getInstance().COLON);
        string resourcePath = jstring_substring(resource, index + startIndex);
        InputStream inputStream = jgetResourceAsStream(resourcePath);
        if (inputStream !is null) {
            return inputStream;
        }
        return inputStream;
    }
    

    void addResource(string resource, Integer value)
    {
    }
}

