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
module org_allbinary_content_NotificationUtil;

import jall;
static import javax_microedition_lcdui_Command;

class NotificationUtil : JObjectBase
{
    alias Command = javax_microedition_lcdui_Command.Command;
    private static __gshared NotificationUtil jcell_SINGLETON;
    private static ref NotificationUtil SINGLETON() { jclinit(); return jcell_SINGLETON; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_SINGLETON = new NotificationUtil();
}
    

    static NotificationUtil getInstance()
    {
        return NotificationUtil.SINGLETON;
    }
    

    void notify(Command command, string resource, string message)
    {
    }
}

