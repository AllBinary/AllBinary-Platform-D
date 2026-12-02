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
module org_allbinary_game_configuration_SaveGameForm;

import jall;
static import javax_microedition_lcdui_CommandListener;
static import javax_microedition_lcdui_TextField;
static import org_allbinary_MIDPUtil;
static import org_allbinary_game_commands_GameCommandsFactory;
static import org_allbinary_graphics_color_BasicColor;
static import org_allbinary_graphics_displayable_screen_CommandForm;
static import org_allbinary_logic_ABSystemWrapper;

class SaveGameForm : org_allbinary_graphics_displayable_screen_CommandForm.CommandForm
{
    alias CommandListener = javax_microedition_lcdui_CommandListener.CommandListener;
    alias TextField = javax_microedition_lcdui_TextField.TextField;
    alias MIDPUtil = org_allbinary_MIDPUtil.MIDPUtil;
    alias GameCommandsFactory = org_allbinary_game_commands_GameCommandsFactory.GameCommandsFactory;
    alias BasicColor = org_allbinary_graphics_color_BasicColor.BasicColor;
    alias CommandForm = org_allbinary_graphics_displayable_screen_CommandForm.CommandForm;
    alias ABSystemWrapper = org_allbinary_logic_ABSystemWrapper.ABSystemWrapper;
    private MIDPUtil meUtil;
    private static __gshared CommandForm jcell_FORM;
    private static ref CommandForm FORM() { jclinit(); return jcell_FORM; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_FORM = CommandForm.getNullCommandForm();
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_SaveGameForm()
{
    this.meUtil = MIDPUtil.getInstance();
}
    static if (__traits(hasMember, org_allbinary_graphics_displayable_screen_CommandForm.CommandForm, "initCommands") && __traits(getOverloads, org_allbinary_graphics_displayable_screen_CommandForm.CommandForm, "initCommands").length > 0) alias initCommands = org_allbinary_graphics_displayable_screen_CommandForm.CommandForm.initCommands;
    

    static CommandForm createForm(CommandListener commandListener, string title, BasicColor backgrounBasicColor, BasicColor foregroundBasicColor)
    {
        SaveGameForm.FORM = new SaveGameForm(commandListener, title, backgrounBasicColor, foregroundBasicColor);
        return SaveGameForm.FORM;
    }
    

    static CommandForm getInstance()
    {
        return SaveGameForm.FORM;
    }
    

    this(CommandListener commandListener, string title, BasicColor backgrounBasicColor, BasicColor foregroundBasicColor)
    {
        super(commandListener, title, backgrounBasicColor, foregroundBasicColor);
        this.jfields_SaveGameForm();
        this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.CONSTRUCTOR);
        string timeString = Long.toString(ABSystemWrapper.getInstance().currentTimeMillis());
        this.meUtil.appendItem(this, new TextField("Name: ", timeString, 30, TextField.ANY));
        this.initCommands(commandListener);
    }
    

    override void initCommands(CommandListener cmdListener)
    {
        GameCommandsFactory gameCommandsFactory = GameCommandsFactory.getInstance();
        this.removeAllCommands();
        this.addCommand(gameCommandsFactory.SAVE);
        this.addCommand(gameCommandsFactory.CLOSE_AND_SHOW_GAME_CANVAS);
        this.setCommandListener(cmdListener);
    }
}

