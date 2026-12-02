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
module org_allbinary_game_configuration_feature_GameFeatureUtil;

import jall;
static import java_util_Enumeration;
static import javax_microedition_lcdui_ChoiceGroup;
static import org_allbinary_TsUtil;
static import org_allbinary_logic_communication_log_LogUtil;
static import org_allbinary_logic_string_StringMaker;
static import org_allbinary_string_CommonLabels;
static import org_allbinary_util_ABHashtable;
static import org_allbinary_util_BasicArrayList;
static import org_allbinary_util_EnumerationUtil;
static import org_allbinary_util_HashtableUtil;
static import org_allbinary_game_configuration_feature_Features;
static import org_allbinary_game_configuration_feature_Feature;
static import org_allbinary_game_configuration_feature_GameFeatureChoiceGroups;

class GameFeatureUtil : JObjectBase
{
    alias Enumeration = java_util_Enumeration.Enumeration;
    alias ChoiceGroup = javax_microedition_lcdui_ChoiceGroup.ChoiceGroup;
    alias TsUtil = org_allbinary_TsUtil.TsUtil;
    alias LogUtil = org_allbinary_logic_communication_log_LogUtil.LogUtil;
    alias StringMaker = org_allbinary_logic_string_StringMaker.StringMaker;
    alias CommonLabels = org_allbinary_string_CommonLabels.CommonLabels;
    alias ABHashtable = org_allbinary_util_ABHashtable.ABHashtable;
    alias BasicArrayList = org_allbinary_util_BasicArrayList.BasicArrayList;
    alias EnumerationUtil = org_allbinary_util_EnumerationUtil.EnumerationUtil;
    alias HashtableUtil = org_allbinary_util_HashtableUtil.HashtableUtil;
    alias Features = org_allbinary_game_configuration_feature_Features.Features;
    alias Feature = org_allbinary_game_configuration_feature_Feature.Feature;
    alias GameFeatureChoiceGroups = org_allbinary_game_configuration_feature_GameFeatureChoiceGroups.GameFeatureChoiceGroups;
    LogUtil logUtil;
    private TsUtil tsUtil;
    private EnumerationUtil enumerationUtil;
    string ON_GAME_FEATURE_CHANGE = "onGameFeatureChange";
    string GAME_FEATURE_CHANGED = "Game Feature Changed: ";
    private static __gshared GameFeatureUtil jcell_instance;
    private static ref GameFeatureUtil instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new GameFeatureUtil();
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_GameFeatureUtil()
{
    this.logUtil = LogUtil.getInstance();
    this.tsUtil = TsUtil.getInstance();
    this.enumerationUtil = EnumerationUtil.getInstance();
}

this()
{
    this.jfields_GameFeatureUtil();
}
    

    static GameFeatureUtil getInstance()
    {
        return GameFeatureUtil.instance;
    }
    

    void setDefault(ChoiceGroup choiceGroup)
    {
        StringMaker stringBuffer = new StringMaker();
        string METHOD_NAME = "setDefault";
        string SELECTED_ARRAY_RETURN = "selectedArray_return[";
        string SELECTED_SEP = "] = ";
        bool[] selectedArray_return = new bool[](choiceGroup.size());
        int total = choiceGroup.getSelectedFlags(selectedArray_return);
        stringBuffer.append("Multiple Total Choices: ");
        stringBuffer.appendint(total);
        this.logUtil.putF(jstr(stringBuffer), this, METHOD_NAME);
        Features features = Features.getInstance();
        for (int index = 0; index < cast(int) selectedArray_return.length; index++) {
            bool isSelected = selectedArray_return[index];
            stringBuffer.delete_(0, stringBuffer.length());
            stringBuffer.append(SELECTED_ARRAY_RETURN);
            stringBuffer.appendint(index);
            stringBuffer.append(SELECTED_SEP);
            stringBuffer.appendboolean(isSelected);
            this.logUtil.putF(jstr(stringBuffer), this, METHOD_NAME);
            string selectedChoiceLabel = choiceGroup.getString(index);
            Feature gameFeature = Feature.getInstance(selectedChoiceLabel);
            if (features.isDefault(gameFeature)) {
                features.add(gameFeature);
                choiceGroup.setSelectedIndex(index, true);
            } else {
                features.remove(gameFeature);
                choiceGroup.setSelectedIndex(index, false);
            }
        }
    }
    

    void updateMultiple(ChoiceGroup choiceGroup)
    {
        StringMaker stringBuffer = new StringMaker();
        string METHOD_NAME = "updateMultiple";
        string SELECTED_ARRAY_RETURN = "selectedArray_return[";
        string SELECTED_SEP = "] = ";
        bool[] selectedArray_return = new bool[](choiceGroup.size());
        int total = choiceGroup.getSelectedFlags(selectedArray_return);
        stringBuffer.append("Multiple Total Choices: ");
        stringBuffer.appendint(total);
        this.logUtil.putF(jstr(stringBuffer), this, METHOD_NAME);
        Features features = Features.getInstance();
        for (int index = 0; index < cast(int) selectedArray_return.length; index++) {
            bool isSelected = selectedArray_return[index];
            stringBuffer.delete_(0, stringBuffer.length());
            stringBuffer.append(SELECTED_ARRAY_RETURN);
            stringBuffer.appendint(index);
            stringBuffer.append(SELECTED_SEP);
            stringBuffer.appendboolean(isSelected);
            this.logUtil.putF(jstr(stringBuffer), this, METHOD_NAME);
            string selectedChoiceLabel = choiceGroup.getString(index);
            Feature gameFeature = Feature.getInstance(selectedChoiceLabel);
            if (!isSelected && features.isFeature(gameFeature)) {
                features.remove(gameFeature);
            } else if (isSelected && !features.isFeature(gameFeature)) {
                features.add(gameFeature);
            }
        }
    }
    

    void updateExclusiveForChoiceGroup(ChoiceGroup choiceGroup)
    {
        StringMaker stringBuffer = new StringMaker();
        string METHOD_NAME = "updateExclusive";
        string SELECTED_ARRAY_RETURN = "selectedArray_return[";
        string SELECTED_SEP = "] = ";
        bool[] selectedArray_return = new bool[](choiceGroup.size());
        int total = choiceGroup.getSelectedFlags(selectedArray_return);
        stringBuffer.append("Exclusive Total Choices: 1==");
        stringBuffer.appendint(total);
        this.logUtil.putF(jstr(stringBuffer), this, METHOD_NAME);
        for (int index = 0; index < cast(int) selectedArray_return.length; index++) {
            bool isSelected = selectedArray_return[index];
            stringBuffer.delete_(0, stringBuffer.length());
            stringBuffer.append(SELECTED_ARRAY_RETURN);
            stringBuffer.appendint(index);
            stringBuffer.append(SELECTED_SEP);
            stringBuffer.appendboolean(isSelected);
            this.logUtil.putF(jstr(stringBuffer), this, METHOD_NAME);
            if (isSelected) {
                string selectedChoiceLabel = choiceGroup.getString(index);
                this.updateExclusive(selectedChoiceLabel);
            }
        }
    }
    

    bool isExclusive(string itemLabel)
    {
        Enumeration enumeration = GameFeatureChoiceGroups.getExclusiveInstance().get().keys();
        string name;
        while (this.enumerationUtil.hasMoreElements(enumeration)) {
            name = jstringOf(this.enumerationUtil.nextElement(enumeration));
            if (this.tsUtil.compareTo(itemLabel, name) == 0) {
                return true;
            }
        }
        return false;
    }
    

    private void updateExclusive(string selectedChoiceLabel)
    {
        this.logUtil.putF(jstr(new StringMaker().append(CommonLabels.getInstance().ITEM_LABEL).append(selectedChoiceLabel)), this, "updateExclusive");
        Feature gameFeature = Feature.getInstance(selectedChoiceLabel);
        ABHashtable hashtable = jcast!(ABHashtable)(GameFeatureChoiceGroups.getExclusiveInstance().get());
        JObject[] objectArray = HashtableUtil.getInstance().getKeysAsArray(hashtable);
        BasicArrayList basicArrayList;
        JObject anyType;
        int size = cast(int) objectArray.length;
        for (int index = 0; index < size; index++) {
            anyType = objectArray[index];
            basicArrayList = jcast!(BasicArrayList)(hashtable.get(anyType));
            this.updateExclusiveList(gameFeature, basicArrayList);
        }
    }
    

    void updateExclusiveList(Feature gameFeature, BasicArrayList list)
    {
        if (list.contains(gameFeature)) {
            Features features = Features.getInstance();
            int addIndex = list.indexOf(gameFeature);
            int size = list.size();
            for (int index = 0; index < size; index++) {
                if (addIndex != index) {
                    features.remove(jcast!(Feature)(list.objectArray[index]));
                } else {
                    features.add(jcast!(Feature)(list.objectArray[index]));
                }
            }
        }
    }
}

