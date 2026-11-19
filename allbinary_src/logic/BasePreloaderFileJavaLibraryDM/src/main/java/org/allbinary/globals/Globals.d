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
module org_allbinary_globals_Globals;

import jall;
static import org_allbinary_logic_communication_log_LogUtil;
static import org_allbinary_logic_string_StringMaker;
static import org_allbinary_logic_string_StringValidationUtil;
static import org_allbinary_logic_system_loader_WebappClassLoaderInfo;
static import org_allbinary_string_CommonSeps;
static import org_allbinary_string_CommonStrings;
static import org_allbinary_globals_AppUrlGlobals;
static import org_allbinary_globals_URLGLOBALS;

class Globals : JObjectBase
{
    alias LogUtil = org_allbinary_logic_communication_log_LogUtil.LogUtil;
    alias StringMaker = org_allbinary_logic_string_StringMaker.StringMaker;
    alias StringValidationUtil = org_allbinary_logic_string_StringValidationUtil.StringValidationUtil;
    alias WebappClassLoaderInfo = org_allbinary_logic_system_loader_WebappClassLoaderInfo.WebappClassLoaderInfo;
    alias CommonSeps = org_allbinary_string_CommonSeps.CommonSeps;
    alias CommonStrings = org_allbinary_string_CommonStrings.CommonStrings;
    alias AppUrlGlobals = org_allbinary_globals_AppUrlGlobals.AppUrlGlobals;
    alias URLGLOBALS = org_allbinary_globals_URLGLOBALS.URLGLOBALS;
    LogUtil logUtil;
    private static __gshared Globals jcell_instance;
    private static ref Globals instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new Globals();
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_Globals()
{
    this.logUtil = LogUtil.getInstance();
}
    

    static Globals getInstance()
    {
        return Globals.instance;
    }
    

    this()
    {
        this.jfields_Globals();
    }
    

    void init_(ClassLoader classLoader, string pathString)
    {
        CommonStrings commonStrings = CommonStrings.getInstance();
        AppUrlGlobals appUrlGlobals = new AppUrlGlobals();
        appUrlGlobals.setWebappPath(pathString);
        URLGLOBALS.init_(appUrlGlobals);
        WebappClassLoaderInfo.setLoader(classLoader);
        StringMaker stringBuffer = new StringMaker();
        stringBuffer.append("Setting Up AllBinary System Configuration Args: ");
        stringBuffer.append(pathString);
        stringBuffer.append(" ClassLoader: ");
        stringBuffer.append(jclassName(classLoader));
        this.logUtil.putF(jstr(stringBuffer), this, commonStrings.INIT);
        StringValidationUtil stringValidationUtil = StringValidationUtil.getInstance();
        if (stringValidationUtil.isEmpty(pathString)) {
            stringBuffer.delete_(0, stringBuffer.length());
            stringBuffer.append("No Path Provided. Using Process Path: ");
            stringBuffer.append(pathString);
            stringBuffer.append(CommonSeps.getInstance().SPACE);
            stringBuffer.append(CommonSeps.getInstance().EQUALS);
            stringBuffer.append(CommonSeps.getInstance().SPACE);
            stringBuffer.append(URLGLOBALS.getWebappPath());
            this.logUtil.putF(jstr(stringBuffer), this, commonStrings.INIT);
        }
        stringBuffer.delete_(0, stringBuffer.length());
        stringBuffer.append("Webapp Path Set To: ");
        stringBuffer.append(URLGLOBALS.getWebappPath());
        this.logUtil.putF(jstr(stringBuffer), this, commonStrings.INIT);
    }
}

