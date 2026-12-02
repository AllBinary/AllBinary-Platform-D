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
module org_allbinary_AppletUtil;

import jall;

//import org.allbinary.logic.communication.log.PreLogUtil;
class AppletUtil : JObjectBase
{
    private static __gshared bool jcell_applet;
    private static ref bool applet() { jclinit(); return jcell_applet; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_applet = false;
}
    

    this()
    {
    }
    

    static void setApplet()
    {
        AppletUtil.applet = true;
    }
    

    static bool isAppletLoader(JObject anyType)
    {
        return AppletUtil.applet;
    }
}

