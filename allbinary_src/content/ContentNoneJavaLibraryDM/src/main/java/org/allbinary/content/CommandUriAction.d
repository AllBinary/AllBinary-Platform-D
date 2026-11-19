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
module org_allbinary_content_CommandUriAction;

import jall;
static import javax_microedition_lcdui_Command;
static import org_allbinary_logic_communication_log_LogUtil;

class CommandUriAction : JObjectBase
{
    alias Command = javax_microedition_lcdui_Command.Command;
    alias LogUtil = org_allbinary_logic_communication_log_LogUtil.LogUtil;
    LogUtil logUtil;
    private static __gshared CommandUriAction jcell_instance;
    private static ref CommandUriAction instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new CommandUriAction();
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_CommandUriAction()
{
    this.logUtil = LogUtil.getInstance();
}

this()
{
    this.jfields_CommandUriAction();
}
    

    static CommandUriAction getInstance()
    {
        return CommandUriAction.instance;
    }
    

    void add(Command command, string url)
    {
    }
    

    void process(Command command)
    {
    }
}

