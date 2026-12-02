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
module org_allbinary_globals_AppUrlGlobals;

import jall;
static import org_allbinary_logic_string_StringUtil;
static import org_allbinary_globals_UrlGlobalsInterface;

//implements
class AppUrlGlobals : org_allbinary_globals_UrlGlobalsInterface.UrlGlobalsInterface
{
    alias StringUtil = org_allbinary_logic_string_StringUtil.StringUtil;
    alias UrlGlobalsInterface = org_allbinary_globals_UrlGlobalsInterface.UrlGlobalsInterface;
    private string path;
    private static __gshared AppUrlGlobals jcell_NULL_APP_URL_GLOBALS;
    static ref AppUrlGlobals NULL_APP_URL_GLOBALS() { jclinit(); return jcell_NULL_APP_URL_GLOBALS; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_NULL_APP_URL_GLOBALS = new AppUrlGlobals();
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_AppUrlGlobals()
{
    this.path = StringUtil.getInstance().EMPTY_STRING;
}

this()
{
    this.jfields_AppUrlGlobals();
}
    static if (__traits(hasMember, org_allbinary_globals_UrlGlobalsInterface.UrlGlobalsInterface, "isTestingMode") && __traits(getOverloads, org_allbinary_globals_UrlGlobalsInterface.UrlGlobalsInterface, "isTestingMode").length > 0) alias isTestingMode = org_allbinary_globals_UrlGlobalsInterface.UrlGlobalsInterface.isTestingMode;
    static if (__traits(hasMember, org_allbinary_globals_UrlGlobalsInterface.UrlGlobalsInterface, "getWebappPath") && __traits(getOverloads, org_allbinary_globals_UrlGlobalsInterface.UrlGlobalsInterface, "getWebappPath").length > 0) alias getWebappPath = org_allbinary_globals_UrlGlobalsInterface.UrlGlobalsInterface.getWebappPath;
    static if (__traits(hasMember, org_allbinary_globals_UrlGlobalsInterface.UrlGlobalsInterface, "getTestHtmlPath") && __traits(getOverloads, org_allbinary_globals_UrlGlobalsInterface.UrlGlobalsInterface, "getTestHtmlPath").length > 0) alias getTestHtmlPath = org_allbinary_globals_UrlGlobalsInterface.UrlGlobalsInterface.getTestHtmlPath;
    static if (__traits(hasMember, org_allbinary_globals_UrlGlobalsInterface.UrlGlobalsInterface, "getMainPath") && __traits(getOverloads, org_allbinary_globals_UrlGlobalsInterface.UrlGlobalsInterface, "getMainPath").length > 0) alias getMainPath = org_allbinary_globals_UrlGlobalsInterface.UrlGlobalsInterface.getMainPath;
    

    override bool isTestingMode()
    {
        return false;
    }
    

    override string getWebappPath()
    {
        return this.path;
    }
    

    void setWebappPath(string path)
    {
        this.path = path;
        if (!(jstring_endsWith(this.path, "\\") || jstring_endsWith(this.path, "/"))) {
            this.path = this.path ~ "\\";
        }
    }
    

    override string getTestHtmlPath()
    {
        return StringUtil.getInstance().EMPTY_STRING;
    }
    

    override string getMainPath()
    {
        return this.path;
    }
}

