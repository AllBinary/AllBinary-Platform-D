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
module org_allbinary_game_configuration_feature_GameFeatureItemStateListener;

import jall;
static import javax_microedition_lcdui_ChoiceGroup;
static import javax_microedition_lcdui_Item;
static import javax_microedition_lcdui_ItemStateListener;
static import org_allbinary_game_configuration_GameConfigurationGauge;
static import org_allbinary_game_configuration_GameConfigurationUtil;
static import org_allbinary_game_configuration_GameOptionsForm;
static import org_allbinary_logic_communication_log_LogUtil;
static import org_allbinary_logic_string_StringMaker;
static import org_allbinary_string_CommonLabels;
static import org_allbinary_string_CommonStrings;
static import org_allbinary_util_BasicArrayList;
static import org_allbinary_util_BasicArrayListD;
static import org_allbinary_game_configuration_feature_GameFeatureFactory;
static import org_allbinary_game_configuration_feature_GameFeature;
static import org_allbinary_game_configuration_feature_GameFeatureUtil;

class GameFeatureItemStateListener : JObjectBase, javax_microedition_lcdui_ItemStateListener.ItemStateListener
{
    alias ChoiceGroup = javax_microedition_lcdui_ChoiceGroup.ChoiceGroup;
    alias Item = javax_microedition_lcdui_Item.Item;
    alias ItemStateListener = javax_microedition_lcdui_ItemStateListener.ItemStateListener;
    alias GameConfigurationGauge = org_allbinary_game_configuration_GameConfigurationGauge.GameConfigurationGauge;
    alias GameConfigurationUtil = org_allbinary_game_configuration_GameConfigurationUtil.GameConfigurationUtil;
    alias GameOptionsForm = org_allbinary_game_configuration_GameOptionsForm.GameOptionsForm;
    alias LogUtil = org_allbinary_logic_communication_log_LogUtil.LogUtil;
    alias StringMaker = org_allbinary_logic_string_StringMaker.StringMaker;
    alias CommonLabels = org_allbinary_string_CommonLabels.CommonLabels;
    alias CommonStrings = org_allbinary_string_CommonStrings.CommonStrings;
    alias BasicArrayList = org_allbinary_util_BasicArrayList.BasicArrayList;
    alias BasicArrayListD = org_allbinary_util_BasicArrayListD.BasicArrayListD;
    alias GameFeatureFactory = org_allbinary_game_configuration_feature_GameFeatureFactory.GameFeatureFactory;
    alias GameFeature = org_allbinary_game_configuration_feature_GameFeature.GameFeature;
    alias GameFeatureUtil = org_allbinary_game_configuration_feature_GameFeatureUtil.GameFeatureUtil;
    LogUtil logUtil;
    private GameOptionsForm gameOptionsForm;
    private static __gshared BasicArrayList jcell_toggleList;
    private static ref BasicArrayList toggleList() { jclinit(); return jcell_toggleList; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_toggleList = new BasicArrayListD();
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_GameFeatureItemStateListener()
{
    this.logUtil = LogUtil.getInstance();
}
    

    this(GameOptionsForm gameOptionsForm)
    {
        this.jfields_GameFeatureItemStateListener();
        this.gameOptionsForm = gameOptionsForm;
        GameFeatureFactory gameFeatureFactory = GameFeatureFactory.getInstance();
        GameFeatureItemStateListener.add(gameFeatureFactory.ARTIFICIAL_INTELLEGENCE_PROCESSOR);
        GameFeatureItemStateListener.add(gameFeatureFactory.COLLIDABLE_INTERFACE_LAYER_PROCESSOR);
        GameFeatureItemStateListener.add(gameFeatureFactory.DAMAGE_FLOATERS);
        GameFeatureItemStateListener.add(gameFeatureFactory.DROPPED_ITEMS);
        GameFeatureItemStateListener.add(gameFeatureFactory.GAME_INPUT_LAYER_PROCESSOR);
        GameFeatureItemStateListener.add(gameFeatureFactory.HEALTH_BARS);
        GameFeatureItemStateListener.add(gameFeatureFactory.SOUND);
        GameFeatureItemStateListener.add(gameFeatureFactory.TICKABLE_LAYER_PROCESSOR);
    }
    

    static void add(GameFeature gameFeature)
    {
        if (!GameFeatureItemStateListener.toggleList.contains(gameFeature)) {
            GameFeatureItemStateListener.toggleList.add(gameFeature);
        }
    }
    

    void itemStateChanged(Item item)
    {
        try {
            string itemLabel = item.getLabel();
            this.logUtil.putF(jstr(new StringMaker().append(CommonLabels.getInstance().ITEM_LABEL).append(itemLabel)), this, "itemStateChanged");
            if ((jcast!(GameConfigurationGauge)(item) !is null)) {
                GameConfigurationUtil.getInstance().change(this.gameOptionsForm, jcast!(GameConfigurationGauge)(item));
            } else if ((jcast!(ChoiceGroup)(item) !is null)) {
                GameFeatureUtil gameFeatureUtil = GameFeatureUtil.getInstance();
                if (gameFeatureUtil.isExclusive(itemLabel)) {
                    gameFeatureUtil.updateExclusiveForChoiceGroup(jcast!(ChoiceGroup)(item));
                } else {
                    gameFeatureUtil.updateMultiple(jcast!(ChoiceGroup)(item));
                }
            }
        } catch (JException e) {
            CommonStrings commonStrings = CommonStrings.getInstance();
            this.logUtil.put(commonStrings.EXCEPTION, this, "itemStateChanged", e);
        }
    }
}

