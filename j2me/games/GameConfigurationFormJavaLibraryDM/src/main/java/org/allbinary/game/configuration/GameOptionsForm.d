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
module org_allbinary_game_configuration_GameOptionsForm;

import jall;
static import javax_microedition_lcdui_Choice;
static import javax_microedition_lcdui_Command;
static import javax_microedition_lcdui_CommandListener;
static import javax_microedition_lcdui_Item;
static import javax_microedition_lcdui_TextField;
static import org_allbinary_MIDPUtil;
static import org_allbinary_game_commands_GameCommandsFactory;
static import org_allbinary_game_configuration_feature_GameFeatureChoiceGroups;
static import org_allbinary_game_configuration_feature_GameFeatureFormUtil;
static import org_allbinary_game_configuration_feature_GameFeatureItemCommandListener;
static import org_allbinary_game_configuration_feature_GameFeatureItemStateListener;
static import org_allbinary_game_configuration_feature_SensorFeatureFactory;
static import org_allbinary_game_configuration_persistance_GameConfigurationPersistanceSingleton;
static import org_allbinary_game_configuration_persistance_KeyValuePersistance;
static import org_allbinary_graphics_color_BasicColor;
static import org_allbinary_graphics_displayable_command_MyCommandsFactory;
static import org_allbinary_graphics_displayable_screen_CommandForm;
static import org_allbinary_input_gyro_OrientationData;
static import org_allbinary_logic_string_StringMaker;
static import org_allbinary_logic_system_security_licensing_AbeClientInformationInterface;
static import org_allbinary_util_BasicArrayList;
static import org_allbinary_util_HashtableUtil;
static import org_allbinary_logic_StdUtil;
static import org_allbinary_util_ABHashtable;
static import org_allbinary_game_configuration_GameConfigurationTextInput;
static import org_allbinary_game_configuration_GameConfigurationSingleton;
static import org_allbinary_game_configuration_GameConfiguration;
static import org_allbinary_game_configuration_GameConfigurationGauge;
static import org_allbinary_game_configuration_GameConfigurationUtil;
static import org_allbinary_game_configuration_GameConfigurationCentral;

class GameOptionsForm : org_allbinary_graphics_displayable_screen_CommandForm.CommandForm
{
    alias Choice = javax_microedition_lcdui_Choice.Choice;
    alias Command = javax_microedition_lcdui_Command.Command;
    alias CommandListener = javax_microedition_lcdui_CommandListener.CommandListener;
    alias Item = javax_microedition_lcdui_Item.Item;
    alias TextField = javax_microedition_lcdui_TextField.TextField;
    alias MIDPUtil = org_allbinary_MIDPUtil.MIDPUtil;
    alias GameCommandsFactory = org_allbinary_game_commands_GameCommandsFactory.GameCommandsFactory;
    alias GameFeatureChoiceGroups = org_allbinary_game_configuration_feature_GameFeatureChoiceGroups.GameFeatureChoiceGroups;
    alias GameFeatureFormUtil = org_allbinary_game_configuration_feature_GameFeatureFormUtil.GameFeatureFormUtil;
    alias GameFeatureItemCommandListener = org_allbinary_game_configuration_feature_GameFeatureItemCommandListener.GameFeatureItemCommandListener;
    alias GameFeatureItemStateListener = org_allbinary_game_configuration_feature_GameFeatureItemStateListener.GameFeatureItemStateListener;
    alias SensorFeatureFactory = org_allbinary_game_configuration_feature_SensorFeatureFactory.SensorFeatureFactory;
    alias GameConfigurationPersistanceSingleton = org_allbinary_game_configuration_persistance_GameConfigurationPersistanceSingleton.GameConfigurationPersistanceSingleton;
    alias KeyValuePersistance = org_allbinary_game_configuration_persistance_KeyValuePersistance.KeyValuePersistance;
    alias BasicColor = org_allbinary_graphics_color_BasicColor.BasicColor;
    alias MyCommandsFactory = org_allbinary_graphics_displayable_command_MyCommandsFactory.MyCommandsFactory;
    alias CommandForm = org_allbinary_graphics_displayable_screen_CommandForm.CommandForm;
    alias OrientationData = org_allbinary_input_gyro_OrientationData.OrientationData;
    alias StringMaker = org_allbinary_logic_string_StringMaker.StringMaker;
    alias AbeClientInformationInterface = org_allbinary_logic_system_security_licensing_AbeClientInformationInterface.AbeClientInformationInterface;
    alias BasicArrayList = org_allbinary_util_BasicArrayList.BasicArrayList;
    alias HashtableUtil = org_allbinary_util_HashtableUtil.HashtableUtil;
    alias StdUtil = org_allbinary_logic_StdUtil.StdUtil;
    alias ABHashtable = org_allbinary_util_ABHashtable.ABHashtable;
    alias GameConfigurationTextInput = org_allbinary_game_configuration_GameConfigurationTextInput.GameConfigurationTextInput;
    alias GameConfigurationSingleton = org_allbinary_game_configuration_GameConfigurationSingleton.GameConfigurationSingleton;
    alias GameConfiguration = org_allbinary_game_configuration_GameConfiguration.GameConfiguration;
    alias GameConfigurationGauge = org_allbinary_game_configuration_GameConfigurationGauge.GameConfigurationGauge;
    alias GameConfigurationUtil = org_allbinary_game_configuration_GameConfigurationUtil.GameConfigurationUtil;
    alias GameConfigurationCentral = org_allbinary_game_configuration_GameConfigurationCentral.GameConfigurationCentral;
    private MIDPUtil meUtil;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_GameOptionsForm()
{
    this.meUtil = MIDPUtil.getInstance();
}
    static if (__traits(hasMember, org_allbinary_graphics_displayable_screen_CommandForm.CommandForm, "initCommands") && __traits(getOverloads, org_allbinary_graphics_displayable_screen_CommandForm.CommandForm, "initCommands").length > 0) alias initCommands = org_allbinary_graphics_displayable_screen_CommandForm.CommandForm.initCommands;
    

    this(CommandListener commandListener, string title, BasicColor backgrounBasicColor, BasicColor foregroundBasicColor)
    {
        super(commandListener, title, backgrounBasicColor, foregroundBasicColor);
        this.jfields_GameOptionsForm();
        this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.CONSTRUCTOR);
        this.addConfiguration();
        GameFeatureFormUtil gameFeatureFormUtil = GameFeatureFormUtil.getInstance();
        gameFeatureFormUtil.addChoiceGroup(this, GameFeatureChoiceGroups.getExclusiveInstance().get(), Choice.EXCLUSIVE);
        gameFeatureFormUtil.addChoiceGroup(this, GameFeatureChoiceGroups.getMultipleInstance().get(), Choice.MULTIPLE);
        this.initCommands(commandListener);
        this.setItemStateListener(new GameFeatureItemStateListener(this));
        this.addTextFieldsIfSimulated();
    }
    

    void closeClientInformation(AbeClientInformationInterface abeClientInformation)
    {
        super.close();
        this.save(abeClientInformation);
    }
    

    private void addTextFieldsIfSimulated()
    {
        string key = OrientationData.getInstance().ORIENTATION_SENSOR_INPUT;
        ABHashtable hashtable = jcast!(ABHashtable)(GameFeatureChoiceGroups.getExclusiveInstance().get());
        if (hashtable !is null) {
            JObject listCanBeNull = hashtable.get(key);
            if (listCanBeNull !is null) {
                BasicArrayList list = jcast!(BasicArrayList)(listCanBeNull);
                if (list.contains(SensorFeatureFactory.getInstance().SIMULATED_ORIENTATION_SENSORS)) {
                    this.addTextFields();
                }
            }
        }
    }
    

    private void addTextFields()
    {
        ABHashtable hashtable = GameConfigurationTextInput.getHashtable();
        int size = hashtable.size();
        JObject[] objectArray = HashtableUtil.getInstance().getKeysAsArray(hashtable);
        GameConfigurationTextInput gameConfigurationTextInput;
        TextField textField;
        for (int index = 0; index < size; index++) {
            gameConfigurationTextInput = jcast!(GameConfigurationTextInput)(hashtable.get(objectArray[index]));
            textField = new TextField(gameConfigurationTextInput.getLabel(), gameConfigurationTextInput.getText(), 30, TextField.ANY);
            this.meUtil.appendItem(this, textField);
        }
    }
    

    private void addConfiguration()
    {
        string METHOD_NAME = "addConfiguration";
        string NAME = "Name: ";
        BasicArrayList list = GameConfigurationSingleton.getInstance().getOptionsBasicArrayList();
        Command GAUGE_CHANGE = MyCommandsFactory.getInstance().GAUGE_CHANGE;
        StringMaker stringMaker = new StringMaker();
        int size = list.size();
        GameConfiguration gameConfiguration;
        GameConfigurationGauge gauge;
        for (int index = 0; index < size; index++) {
            gameConfiguration = jcast!(GameConfiguration)(list.objectArray[index]);
            stringMaker.delete_(0, stringMaker.length());
            this.logUtil.putF(jstr(stringMaker.append(NAME).append(jstr(gameConfiguration))), this, METHOD_NAME);
            gauge = new GameConfigurationGauge(gameConfiguration);
            gauge.setDefaultCommand(GAUGE_CHANGE);
            gauge.setItemCommandListener(new GameFeatureItemCommandListener(this));
            this.meUtil.appendItem(this, gauge);
        }
    }
    

    override void initCommands(CommandListener cmdListener)
    {
        GameCommandsFactory gameCommandsFactory = GameCommandsFactory.getInstance();
        this.removeAllCommands();
        this.addCommand(gameCommandsFactory.CLOSE_OPTIONS);
        this.addCommand(gameCommandsFactory.DEFAULT_OPTIONS);
        this.setCommandListener(cmdListener);
    }
    

    void save(AbeClientInformationInterface abeClientInformation)
    {
        int size = this.size();
        Item item;
        for (int index = 0; index < size; index++) {
            item = jcast!(Item)(this.get(index));
            if ((jcast!(GameConfigurationGauge)(item) !is null)) {
                GameConfigurationUtil.getInstance().update(jcast!(GameConfigurationGauge)(item));
            } else if ((jcast!(TextField)(item) !is null)) {
                GameConfigurationTextInput.update(jcast!(TextField)(item));
            }
        }
        GameConfigurationUtil.getInstance().updateCompetitionValue();
        ABHashtable hashtable = StdUtil.getInstance().createHashtable();
        GameConfiguration SCALE = GameConfigurationCentral.getInstance().SCALE;
        hashtable.put(SCALE.getName(), Integer.toString(SCALE.getValue().intValue()));
        KeyValuePersistance keyValuePersistance = GameConfigurationPersistanceSingleton.getInstance();
        keyValuePersistance.clear();
        keyValuePersistance.loadAll(abeClientInformation);
        BasicArrayList list = keyValuePersistance.getIds();
        keyValuePersistance.save(abeClientInformation, hashtable);
        int size2 = list.size();
        Integer integer;
        for (int index = 0; index < size2; index++) {
            integer = jcast!(Integer)(list.objectArray[index]);
            keyValuePersistance.delete_(abeClientInformation, integer.intValue());
        }
    }
}

