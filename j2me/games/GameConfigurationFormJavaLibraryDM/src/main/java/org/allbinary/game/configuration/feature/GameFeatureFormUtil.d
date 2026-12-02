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
module org_allbinary_game_configuration_feature_GameFeatureFormUtil;

import jall;
static import javax_microedition_lcdui_ChoiceGroup;
static import javax_microedition_lcdui_Item;
static import javax_microedition_lcdui_NullImage;
static import org_allbinary_MIDPUtil;
static import org_allbinary_game_configuration_GameConfigurationGauge;
static import org_allbinary_game_configuration_GameConfigurationUtil;
static import org_allbinary_graphics_displayable_screen_CommandForm;
static import org_allbinary_logic_communication_log_LogUtil;
static import org_allbinary_logic_string_StringMaker;
static import org_allbinary_logic_string_StringUtil;
static import org_allbinary_util_ABHashtable;
static import org_allbinary_util_BasicArrayList;
static import org_allbinary_util_HashtableUtil;
static import org_allbinary_game_configuration_feature_Features;
static import org_allbinary_game_configuration_feature_Feature;
static import org_allbinary_game_configuration_feature_GameFeatureUtil;

class GameFeatureFormUtil : JObjectBase
{
    alias ChoiceGroup = javax_microedition_lcdui_ChoiceGroup.ChoiceGroup;
    alias Item = javax_microedition_lcdui_Item.Item;
    alias NullImage = javax_microedition_lcdui_NullImage.NullImage;
    alias MIDPUtil = org_allbinary_MIDPUtil.MIDPUtil;
    alias GameConfigurationGauge = org_allbinary_game_configuration_GameConfigurationGauge.GameConfigurationGauge;
    alias GameConfigurationUtil = org_allbinary_game_configuration_GameConfigurationUtil.GameConfigurationUtil;
    alias CommandForm = org_allbinary_graphics_displayable_screen_CommandForm.CommandForm;
    alias LogUtil = org_allbinary_logic_communication_log_LogUtil.LogUtil;
    alias StringMaker = org_allbinary_logic_string_StringMaker.StringMaker;
    alias StringUtil = org_allbinary_logic_string_StringUtil.StringUtil;
    alias ABHashtable = org_allbinary_util_ABHashtable.ABHashtable;
    alias BasicArrayList = org_allbinary_util_BasicArrayList.BasicArrayList;
    alias HashtableUtil = org_allbinary_util_HashtableUtil.HashtableUtil;
    alias Features = org_allbinary_game_configuration_feature_Features.Features;
    alias Feature = org_allbinary_game_configuration_feature_Feature.Feature;
    alias GameFeatureUtil = org_allbinary_game_configuration_feature_GameFeatureUtil.GameFeatureUtil;
    LogUtil logUtil;
    private MIDPUtil meUtil;
    private static __gshared GameFeatureFormUtil jcell_instance;
    private static ref GameFeatureFormUtil instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new GameFeatureFormUtil();
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_GameFeatureFormUtil()
{
    this.logUtil = LogUtil.getInstance();
    this.meUtil = MIDPUtil.getInstance();
}

this()
{
    this.jfields_GameFeatureFormUtil();
}
    

    static GameFeatureFormUtil getInstance()
    {
        return GameFeatureFormUtil.instance;
    }
    

    ChoiceGroup getChoiceGroup(ABHashtable hashtable, string name, int option)
    {
        StringMaker stringMaker = new StringMaker();
        ChoiceGroup choiceGroup = new ChoiceGroup(name, option, StringUtil.getInstance().getArrayInstance(), NullImage.NULL_IMAGE_ARRAY);
        BasicArrayList list = jcast!(BasicArrayList)(hashtable.get(name));
        Features features = Features.getInstance();
        string ADD_CHOICE = ": Adding Choice: ";
        string GET_CHOICE_GROUP = "getChoiceGroup";
        int size = list.size();
        for (int index = 0; index < size; index++) {
            Feature gameFeature = jcast!(Feature)(list.objectArray[index]);
            stringMaker.delete_(0, stringMaker.length());
            this.logUtil.putF(jstr(stringMaker.append(name).append(ADD_CHOICE).append(jstr(gameFeature))), this, GET_CHOICE_GROUP);
            choiceGroup.append(jstr(gameFeature), NullImage.NULL_IMAGE);
            if (features.isFeature(gameFeature)) {
                choiceGroup.setSelectedIndex(index, true);
            }
        }
        return choiceGroup;
    }
    

    void addChoiceGroup(CommandForm form, ABHashtable hashtable, int option)
    {
        StringMaker stringMaker = new StringMaker();
        string ADDING_CHOICE_GROUP = "Adding Choice Group: ";
        string ADD_CHOICE_GROUP = "addChoiceGroup";
        int size = hashtable.size();
        JObject[] objectArray = HashtableUtil.getInstance().getKeysAsArray(hashtable);
        string name;
        for (int index = 0; index < size; index++) {
            name = jstringOf(objectArray[index]);
            stringMaker.delete_(0, stringMaker.length());
            this.logUtil.putF(jstr(stringMaker.append(ADDING_CHOICE_GROUP).append(name)), this, ADD_CHOICE_GROUP);
            this.meUtil.appendItem(form, this.getChoiceGroup(hashtable, name, option));
        }
    }
    

    void setDefault(CommandForm form)
    {
        int size = form.size();
        for (int index = 0; index < size; index++) {
            Item item = jcast!(Item)(form.get(index));
            if ((jcast!(GameConfigurationGauge)(item) !is null)) {
                GameConfigurationUtil.getInstance().setDefault(jcast!(GameConfigurationGauge)(item));
            } else if ((jcast!(ChoiceGroup)(item) !is null)) {
                GameFeatureUtil.getInstance().setDefault(jcast!(ChoiceGroup)(item));
            }
        }
    }
}

