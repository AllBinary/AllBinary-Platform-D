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
module org_allbinary_game_configuration_feature_GameFeatureItemCommandListener;

import jall;
static import javax_microedition_lcdui_Command;
static import javax_microedition_lcdui_Item;
static import javax_microedition_lcdui_ItemCommandListener;
static import org_allbinary_game_configuration_GameConfigurationGauge;
static import org_allbinary_game_configuration_GameConfigurationUtil;
static import org_allbinary_game_configuration_GameOptionsForm;
static import org_allbinary_logic_communication_log_LogUtil;
static import org_allbinary_logic_string_StringMaker;
static import org_allbinary_midlet_MidletStrings;
static import org_allbinary_string_CommonLabels;
static import org_allbinary_string_CommonStrings;

class GameFeatureItemCommandListener : JObjectBase, javax_microedition_lcdui_ItemCommandListener.ItemCommandListener
{
    alias Command = javax_microedition_lcdui_Command.Command;
    alias Item = javax_microedition_lcdui_Item.Item;
    alias ItemCommandListener = javax_microedition_lcdui_ItemCommandListener.ItemCommandListener;
    alias GameConfigurationGauge = org_allbinary_game_configuration_GameConfigurationGauge.GameConfigurationGauge;
    alias GameConfigurationUtil = org_allbinary_game_configuration_GameConfigurationUtil.GameConfigurationUtil;
    alias GameOptionsForm = org_allbinary_game_configuration_GameOptionsForm.GameOptionsForm;
    alias LogUtil = org_allbinary_logic_communication_log_LogUtil.LogUtil;
    alias StringMaker = org_allbinary_logic_string_StringMaker.StringMaker;
    alias MidletStrings = org_allbinary_midlet_MidletStrings.MidletStrings;
    alias CommonLabels = org_allbinary_string_CommonLabels.CommonLabels;
    alias CommonStrings = org_allbinary_string_CommonStrings.CommonStrings;
    LogUtil logUtil;
    private GameOptionsForm gameOptionsForm;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_GameFeatureItemCommandListener()
{
    this.logUtil = LogUtil.getInstance();
}
    

    this(GameOptionsForm gameOptionsForm)
    {
        this.jfields_GameFeatureItemCommandListener();
        this.gameOptionsForm = gameOptionsForm;
    }
    

    void commandAction(Command command, Item item)
    {
        try {
            string itemLabel = item.getLabel();
            this.logUtil.putF(jstr(new StringMaker().append(CommonLabels.getInstance().ITEM_LABEL).append(itemLabel)), this, MidletStrings.getInstance().COMMAND_ACTION);
            if ((jcast!(GameConfigurationGauge)(item) !is null)) {
                GameConfigurationUtil.getInstance().change(this.gameOptionsForm, jcast!(GameConfigurationGauge)(item));
            }
        } catch (JException e) {
            CommonStrings commonStrings = CommonStrings.getInstance();
            this.logUtil.put(commonStrings.EXCEPTION, this, MidletStrings.getInstance().COMMAND_ACTION, e);
        }
    }
}

