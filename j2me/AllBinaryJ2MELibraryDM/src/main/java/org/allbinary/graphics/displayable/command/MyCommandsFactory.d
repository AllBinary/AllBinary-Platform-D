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
module org_allbinary_graphics_displayable_command_MyCommandsFactory;

import jall;
static import javax_microedition_lcdui_Command;
static import org_allbinary_logic_string_StringUtil;

class MyCommandsFactory : JObjectBase
{
    alias Command = javax_microedition_lcdui_Command.Command;
    alias StringUtil = org_allbinary_logic_string_StringUtil.StringUtil;
    Command NO_COMMAND;
    Command GAUGE_CHANGE;
    Command SET_DISPLAYABLE;
    Command PAUSE_COMMAND;
    Command RESUME_COMMAND;
    private static __gshared MyCommandsFactory jcell_instance;
    private static ref MyCommandsFactory instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new MyCommandsFactory();
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_MyCommandsFactory()
{
    this.NO_COMMAND = new Command(StringUtil.getInstance().EMPTY_STRING, StringUtil.getInstance().EMPTY_STRING, -1, -1);
    this.GAUGE_CHANGE = new Command("GAUGE_CHANGE", StringUtil.getInstance().EMPTY_STRING, Command.ITEM, 1);
    this.SET_DISPLAYABLE = new Command("Display", StringUtil.getInstance().EMPTY_STRING, Command.SCREEN, 2);
    this.PAUSE_COMMAND = new Command("Pause", StringUtil.getInstance().EMPTY_STRING, Command.SCREEN, 0);
    this.RESUME_COMMAND = new Command("Resume", StringUtil.getInstance().EMPTY_STRING, Command.SCREEN, 0);
}
    

    static MyCommandsFactory getInstance()
    {
        return MyCommandsFactory.instance;
    }
    

    this()
    {
        this.jfields_MyCommandsFactory();
    }
}

