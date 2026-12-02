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
module org_allbinary_game_configuration_GameDifficultyOptions;

import jall;
static import javax_microedition_lcdui_Choice;
static import javax_microedition_lcdui_ChoiceGroup;
static import javax_microedition_lcdui_CommandListener;
static import javax_microedition_lcdui_NullImage;
static import org_allbinary_MIDPUtil;
static import org_allbinary_game_commands_GameCommandsFactory;
static import org_allbinary_game_configuration_persistance_GameDifficultyFactory;
static import org_allbinary_graphics_color_BasicColor;
static import org_allbinary_graphics_displayable_screen_CommandForm;
static import org_allbinary_logic_string_StringMaker;
static import org_allbinary_logic_string_StringUtil;
static import org_allbinary_util_BasicArrayList;

class GameDifficultyOptions : org_allbinary_graphics_displayable_screen_CommandForm.CommandForm
{
    alias Choice = javax_microedition_lcdui_Choice.Choice;
    alias ChoiceGroup = javax_microedition_lcdui_ChoiceGroup.ChoiceGroup;
    alias CommandListener = javax_microedition_lcdui_CommandListener.CommandListener;
    alias NullImage = javax_microedition_lcdui_NullImage.NullImage;
    alias MIDPUtil = org_allbinary_MIDPUtil.MIDPUtil;
    alias GameCommandsFactory = org_allbinary_game_commands_GameCommandsFactory.GameCommandsFactory;
    alias GameDifficultyFactory = org_allbinary_game_configuration_persistance_GameDifficultyFactory.GameDifficultyFactory;
    alias BasicColor = org_allbinary_graphics_color_BasicColor.BasicColor;
    alias CommandForm = org_allbinary_graphics_displayable_screen_CommandForm.CommandForm;
    alias StringMaker = org_allbinary_logic_string_StringMaker.StringMaker;
    alias StringUtil = org_allbinary_logic_string_StringUtil.StringUtil;
    alias BasicArrayList = org_allbinary_util_BasicArrayList.BasicArrayList;
    private MIDPUtil meUtil;
    private BasicArrayList list;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_GameDifficultyOptions()
{
    this.meUtil = MIDPUtil.getInstance();
}
    static if (__traits(hasMember, org_allbinary_graphics_displayable_screen_CommandForm.CommandForm, "open") && __traits(getOverloads, org_allbinary_graphics_displayable_screen_CommandForm.CommandForm, "open").length > 0) alias open = org_allbinary_graphics_displayable_screen_CommandForm.CommandForm.open;
    static if (__traits(hasMember, org_allbinary_graphics_displayable_screen_CommandForm.CommandForm, "close") && __traits(getOverloads, org_allbinary_graphics_displayable_screen_CommandForm.CommandForm, "close").length > 0) alias close = org_allbinary_graphics_displayable_screen_CommandForm.CommandForm.close;
    static if (__traits(hasMember, org_allbinary_graphics_displayable_screen_CommandForm.CommandForm, "initCommands") && __traits(getOverloads, org_allbinary_graphics_displayable_screen_CommandForm.CommandForm, "initCommands").length > 0) alias initCommands = org_allbinary_graphics_displayable_screen_CommandForm.CommandForm.initCommands;
    static if (__traits(hasMember, org_allbinary_graphics_displayable_screen_CommandForm.CommandForm, "update") && __traits(getOverloads, org_allbinary_graphics_displayable_screen_CommandForm.CommandForm, "update").length > 0) alias update = org_allbinary_graphics_displayable_screen_CommandForm.CommandForm.update;
    

    this(CommandListener commandListener, string title, BasicArrayList list, BasicColor backgrounBasicColor, BasicColor foregroundBasicColor)
    {
        super(commandListener, title, backgrounBasicColor, foregroundBasicColor);
        this.jfields_GameDifficultyOptions();
        this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.CONSTRUCTOR);
        this.list = list;
        this.update();
        this.initCommands(commandListener);
        GameDifficultyFactory gameDifficultyFactory = GameDifficultyFactory.getInstance();
        this.setSelectedId(gameDifficultyFactory.getLevel());
    }
    

    override void open()
    {
        super.open();
    }
    

    override void close()
    {
        super.close();
        this.save();
    }
    

    void save()
    {
        GameDifficultyFactory gameDifficultyFactory = GameDifficultyFactory.getInstance();
        gameDifficultyFactory.setLevel(this.getSelectedId());
    }
    

    override void initCommands(CommandListener cmdListener)
    {
        GameCommandsFactory gameCommandsFactory = GameCommandsFactory.getInstance();
        this.removeAllCommands();
        this.addCommand(gameCommandsFactory.CLOSE_AND_SHOW_GAME_CANVAS);
        this.setCommandListener(cmdListener);
    }
    

    override void update()
    {
        this.deleteAll();
        this.add(this.list, "Difficulty", Choice.EXCLUSIVE);
        super.update();
    }
    

    private void add(BasicArrayList list, string name, int option)
    {
        ChoiceGroup choiceGroup = this.getChoiceGroup(list, name, option);
        if (list.size() > 0) {
            choiceGroup.setSelectedIndex(0, true);
        }
        this.meUtil.appendItem(this, choiceGroup);
    }
    

    private ChoiceGroup getChoiceGroup(BasicArrayList list, string name, int option)
    {
        string METHOD_NAME = "addChoiceGroup";
        string NAME = "Adding Choice: ";
        ChoiceGroup choiceGroup = new ChoiceGroup(name, option, StringUtil.getInstance().getArrayInstance(), NullImage.NULL_IMAGE_ARRAY);
        int size = list.size();
        JObject anyType;
        for (int index = 0; index < size; index++) {
            anyType = list.objectArray[index];
            this.logUtil.putF(jstr(new StringMaker().append(NAME).append(jstr(anyType))), this, METHOD_NAME);
            choiceGroup.append(jstr(anyType), NullImage.NULL_IMAGE);
        }
        return choiceGroup;
    }
    

    void setSelectedId(int id)
    {
        ChoiceGroup choiceGroup = jcast!(ChoiceGroup)(this.get(0));
        choiceGroup.setSelectedIndex(id, true);
    }
    

    int getSelectedId()
    {
        ChoiceGroup choiceGroup = jcast!(ChoiceGroup)(this.get(0));
        return choiceGroup.getSelectedIndex();
    }
    

    int getSelectedText()
    {
        ChoiceGroup choiceGroup = jcast!(ChoiceGroup)(this.get(0));
        int value = Integer.valueOf(choiceGroup.getString(choiceGroup.getSelectedIndex())).intValue();
        return value;
    }
}

