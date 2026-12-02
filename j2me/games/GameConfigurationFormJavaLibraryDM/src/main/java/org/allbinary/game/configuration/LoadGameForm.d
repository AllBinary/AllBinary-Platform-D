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
module org_allbinary_game_configuration_LoadGameForm;

import jall;
static import javax_microedition_lcdui_Choice;
static import javax_microedition_lcdui_ChoiceGroup;
static import javax_microedition_lcdui_CommandListener;
static import javax_microedition_lcdui_Item;
static import javax_microedition_lcdui_NullImage;
static import javax_microedition_lcdui_StringItem;
static import org_allbinary_MIDPUtil;
static import org_allbinary_game_commands_GameCommandsFactory;
static import org_allbinary_game_configuration_persistance_GamePersistanceSingleton;
static import org_allbinary_graphics_color_BasicColor;
static import org_allbinary_graphics_displayable_screen_CommandForm;
static import org_allbinary_logic_string_StringMaker;
static import org_allbinary_logic_string_StringUtil;
static import org_allbinary_util_BasicArrayList;

class LoadGameForm : org_allbinary_graphics_displayable_screen_CommandForm.CommandForm
{
    alias Choice = javax_microedition_lcdui_Choice.Choice;
    alias ChoiceGroup = javax_microedition_lcdui_ChoiceGroup.ChoiceGroup;
    alias CommandListener = javax_microedition_lcdui_CommandListener.CommandListener;
    alias Item = javax_microedition_lcdui_Item.Item;
    alias NullImage = javax_microedition_lcdui_NullImage.NullImage;
    alias StringItem = javax_microedition_lcdui_StringItem.StringItem;
    alias MIDPUtil = org_allbinary_MIDPUtil.MIDPUtil;
    alias GameCommandsFactory = org_allbinary_game_commands_GameCommandsFactory.GameCommandsFactory;
    alias GamePersistanceSingleton = org_allbinary_game_configuration_persistance_GamePersistanceSingleton.GamePersistanceSingleton;
    alias BasicColor = org_allbinary_graphics_color_BasicColor.BasicColor;
    alias CommandForm = org_allbinary_graphics_displayable_screen_CommandForm.CommandForm;
    alias StringMaker = org_allbinary_logic_string_StringMaker.StringMaker;
    alias StringUtil = org_allbinary_logic_string_StringUtil.StringUtil;
    alias BasicArrayList = org_allbinary_util_BasicArrayList.BasicArrayList;
    private MIDPUtil meUtil;
    private bool areChoices;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_LoadGameForm()
{
    this.meUtil = MIDPUtil.getInstance();
}
    static if (__traits(hasMember, org_allbinary_graphics_displayable_screen_CommandForm.CommandForm, "initCommands") && __traits(getOverloads, org_allbinary_graphics_displayable_screen_CommandForm.CommandForm, "initCommands").length > 0) alias initCommands = org_allbinary_graphics_displayable_screen_CommandForm.CommandForm.initCommands;
    static if (__traits(hasMember, org_allbinary_graphics_displayable_screen_CommandForm.CommandForm, "update") && __traits(getOverloads, org_allbinary_graphics_displayable_screen_CommandForm.CommandForm, "update").length > 0) alias update = org_allbinary_graphics_displayable_screen_CommandForm.CommandForm.update;
    

    this(CommandListener commandListener, string title, BasicColor backgrounBasicColor, BasicColor foregroundBasicColor)
    {
        super(commandListener, title, backgrounBasicColor, foregroundBasicColor);
        this.jfields_LoadGameForm();
        this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.CONSTRUCTOR);
        this.update();
        this.initCommands(commandListener);
    }
    

    override void initCommands(CommandListener cmdListener)
    {
        GameCommandsFactory gameCommandsFactory = GameCommandsFactory.getInstance();
        this.removeAllCommands();
        this.addCommand(gameCommandsFactory.LOAD_FILE);
        this.addCommand(gameCommandsFactory.DELETE_FILE);
        this.addCommand(gameCommandsFactory.CLOSE_AND_SHOW_GAME_CANVAS);
        this.setCommandListener(cmdListener);
    }
    

    override void update()
    {
        BasicArrayList list = GamePersistanceSingleton.getInstance().getIds();
        this.deleteAll();
        if (list.size() > 0) {
            this.add(list, "Select A Saved Game", Choice.EXCLUSIVE);
            this.areChoices = true;
        } else {
            this.meUtil.appendItem(this, new StringItem("No Saved Games", StringUtil.getInstance().EMPTY_STRING, Item.PLAIN));
            this.areChoices = false;
        }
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
        string METHOD_NAME = "getChoiceGroup";
        string ADDING_CHOICE = "Adding Choice: ";
        ChoiceGroup choiceGroup = new ChoiceGroup(name, option, StringUtil.getInstance().getArrayInstance(), NullImage.NULL_IMAGE_ARRAY);
        int size = list.size();
        for (int index = 0; index < size; index++) {
            JObject anyType = list.objectArray[index];
            this.logUtil.putF(jstr(new StringMaker().append(ADDING_CHOICE).append(jstr(anyType))), this, METHOD_NAME);
            choiceGroup.append(jstr(anyType), NullImage.NULL_IMAGE);
        }
        return choiceGroup;
    }
    

    int getSelectedId()
    {
        if (this.areChoices) {
            ChoiceGroup choiceGroup = jcast!(ChoiceGroup)(this.get(0));
            return choiceGroup.getSelectedIndex();
        } else {
            return -1;
        }
        return 0;
    }
    

    int getSelectedText()
    {
        if (this.areChoices) {
            ChoiceGroup choiceGroup = jcast!(ChoiceGroup)(this.get(0));
            int value = Integer.valueOf(choiceGroup.getString(choiceGroup.getSelectedIndex())).intValue();
            return value;
        } else {
            return -1;
        }
        return 0;
    }
}

