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
module org_allbinary_game_configuration_InGameOptionsForm;

import jall;
static import javax_microedition_lcdui_Choice;
static import javax_microedition_lcdui_Command;
static import javax_microedition_lcdui_CommandListener;
static import org_allbinary_game_commands_GameCommandsFactory;
static import org_allbinary_game_configuration_feature_GameFeatureFormUtil;
static import org_allbinary_game_configuration_feature_InGameFeatureChoiceGroups;
static import org_allbinary_graphics_color_BasicColor;
static import org_allbinary_graphics_displayable_screen_CommandForm;
static import org_allbinary_logic_string_StringUtil;

class InGameOptionsForm : org_allbinary_graphics_displayable_screen_CommandForm.CommandForm
{
    alias Choice = javax_microedition_lcdui_Choice.Choice;
    alias Command = javax_microedition_lcdui_Command.Command;
    alias CommandListener = javax_microedition_lcdui_CommandListener.CommandListener;
    alias GameCommandsFactory = org_allbinary_game_commands_GameCommandsFactory.GameCommandsFactory;
    alias GameFeatureFormUtil = org_allbinary_game_configuration_feature_GameFeatureFormUtil.GameFeatureFormUtil;
    alias InGameFeatureChoiceGroups = org_allbinary_game_configuration_feature_InGameFeatureChoiceGroups.InGameFeatureChoiceGroups;
    alias BasicColor = org_allbinary_graphics_color_BasicColor.BasicColor;
    alias CommandForm = org_allbinary_graphics_displayable_screen_CommandForm.CommandForm;
    alias StringUtil = org_allbinary_logic_string_StringUtil.StringUtil;
    private static __gshared Command jcell_DISPLAY;
    static ref Command DISPLAY() { jclinit(); return jcell_DISPLAY; }
    private static __gshared Command jcell_SAVE;
    static ref Command SAVE() { jclinit(); return jcell_SAVE; }
    private static __gshared Command jcell_DEFAULT;
    static ref Command DEFAULT() { jclinit(); return jcell_DEFAULT; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_DISPLAY = new Command("Options In Game", StringUtil.getInstance().EMPTY_STRING, Command.SCREEN, 1);
    jcell_SAVE = new Command("Save", StringUtil.getInstance().EMPTY_STRING, Command.SCREEN, 1);
    jcell_DEFAULT = new Command("Default", StringUtil.getInstance().EMPTY_STRING, Command.SCREEN, 1);
}
    static if (__traits(hasMember, org_allbinary_graphics_displayable_screen_CommandForm.CommandForm, "initCommands") && __traits(getOverloads, org_allbinary_graphics_displayable_screen_CommandForm.CommandForm, "initCommands").length > 0) alias initCommands = org_allbinary_graphics_displayable_screen_CommandForm.CommandForm.initCommands;
    

    this(CommandListener commandListener, string title, BasicColor backgrounBasicColor, BasicColor foregroundBasicColor)
    {
        super(commandListener, title, backgrounBasicColor, foregroundBasicColor);
        this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.CONSTRUCTOR);
        GameFeatureFormUtil gameFeatureFormUtil = GameFeatureFormUtil.getInstance();
        gameFeatureFormUtil.addChoiceGroup(this, InGameFeatureChoiceGroups.getExclusiveInstance().get(), Choice.EXCLUSIVE);
        gameFeatureFormUtil.addChoiceGroup(this, InGameFeatureChoiceGroups.getMultipleInstance().get(), Choice.MULTIPLE);
        this.initCommands(commandListener);
    }
    

    override void initCommands(CommandListener cmdListener)
    {
        this.removeAllCommands();
        this.addCommand(GameCommandsFactory.getInstance().CLOSE_AND_SHOW_GAME_CANVAS);
        this.addCommand(InGameOptionsForm.DEFAULT);
        this.setCommandListener(cmdListener);
    }
}

