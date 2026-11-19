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
module org_allbinary_globals_URLGLOBALS;

import jall;
static import org_allbinary_globals_AppUrlGlobals;
static import org_allbinary_globals_UrlGlobalsInterface;

class URLGLOBALS : JObjectBase
{
    alias AppUrlGlobals = org_allbinary_globals_AppUrlGlobals.AppUrlGlobals;
    alias UrlGlobalsInterface = org_allbinary_globals_UrlGlobalsInterface.UrlGlobalsInterface;
    private static __gshared UrlGlobalsInterface jcell_urlGlobalsInterface;
    private static ref UrlGlobalsInterface urlGlobalsInterface() { jclinit(); return jcell_urlGlobalsInterface; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_urlGlobalsInterface = AppUrlGlobals.NULL_APP_URL_GLOBALS;
}
    

    static void init_(UrlGlobalsInterface urlGlobalsInterface)
    {
        URLGLOBALS.urlGlobalsInterface = urlGlobalsInterface;
    }
    

    static bool isTestingMode()
    {
        return URLGLOBALS.urlGlobalsInterface.isTestingMode();
    }
    

    static string getWebappPath()
    {
        return URLGLOBALS.urlGlobalsInterface.getWebappPath();
    }
    

    static string getTestHtmlPath()
    {
        return URLGLOBALS.urlGlobalsInterface.getTestHtmlPath();
    }
    

    static string getMainPath()
    {
        return URLGLOBALS.urlGlobalsInterface.getMainPath();
    }
}

