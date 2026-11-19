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
module org_allbinary_game_configuration_event_BaseChangedGameFeatureListener;

import jall;
static import org_allbinary_game_configuration_feature_Feature;
static import org_allbinary_game_configuration_feature_Features;
static import org_allbinary_game_configuration_feature_GameFeatureUtil;
static import org_allbinary_logic_communication_log_ForcedLogUtil;
static import org_allbinary_logic_communication_log_LogUtil;
static import org_allbinary_logic_string_StringMaker;
static import org_allbinary_logic_string_StringUtil;
static import org_allbinary_logic_util_event_AllBinaryEventObject;
static import org_allbinary_string_CommonStrings;
static import org_allbinary_util_BasicArrayList;
static import org_allbinary_util_BasicArrayListD;
static import org_allbinary_game_configuration_event_GameFeatureListenerInterface;
static import org_allbinary_game_configuration_event_GameFeatureEvent;

class BaseChangedGameFeatureListener : JObjectBase, org_allbinary_game_configuration_event_GameFeatureListenerInterface.GameFeatureListenerInterface
{
    alias Feature = org_allbinary_game_configuration_feature_Feature.Feature;
    alias Features = org_allbinary_game_configuration_feature_Features.Features;
    alias GameFeatureUtil = org_allbinary_game_configuration_feature_GameFeatureUtil.GameFeatureUtil;
    alias ForcedLogUtil = org_allbinary_logic_communication_log_ForcedLogUtil.ForcedLogUtil;
    alias LogUtil = org_allbinary_logic_communication_log_LogUtil.LogUtil;
    alias StringMaker = org_allbinary_logic_string_StringMaker.StringMaker;
    alias StringUtil = org_allbinary_logic_string_StringUtil.StringUtil;
    alias AllBinaryEventObject = org_allbinary_logic_util_event_AllBinaryEventObject.AllBinaryEventObject;
    alias CommonStrings = org_allbinary_string_CommonStrings.CommonStrings;
    alias BasicArrayList = org_allbinary_util_BasicArrayList.BasicArrayList;
    alias BasicArrayListD = org_allbinary_util_BasicArrayListD.BasicArrayListD;
    alias GameFeatureListenerInterface = org_allbinary_game_configuration_event_GameFeatureListenerInterface.GameFeatureListenerInterface;
    alias GameFeatureEvent = org_allbinary_game_configuration_event_GameFeatureEvent.GameFeatureEvent;
    LogUtil logUtil;
    GameFeatureUtil gameFeatureUtil;
    BasicArrayList list;
    private bool changed = true;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_BaseChangedGameFeatureListener()
{
    this.logUtil = LogUtil.getInstance();
    this.gameFeatureUtil = GameFeatureUtil.getInstance();
    this.list = new BasicArrayListD();
}

this()
{
    this.jfields_BaseChangedGameFeatureListener();
}
    

    void onEvent(AllBinaryEventObject eventObject)
    {
        ForcedLogUtil.log(CommonStrings.getInstance().NOT_IMPLEMENTED, this);
    }
    

    void onGameFeatureChange(GameFeatureEvent gameFeatureEvent)
    {
        this.logUtil.putF(jstr(new StringMaker().append(this.gameFeatureUtil.GAME_FEATURE_CHANGED).append(gameFeatureEvent.getWhatChanged())), this, this.gameFeatureUtil.ON_GAME_FEATURE_CHANGE);
        this.list.add(gameFeatureEvent.getGameOption());
        this.setChanged(true);
    }
    

    void add(Feature gameFeature)
    {
        this.list.add(gameFeature);
    }
    

    void remove(Feature gameFeature)
    {
        this.list.remove(gameFeature);
    }
    

    void setChanged(bool initialized)
    {
        this.changed = initialized;
        if (!this.isChanged()) {
            this.list.clear();
        }
    }
    

    bool isChangedFeature(Feature gameFeature)
    {
        bool isChanged = this.list.contains(gameFeature);
        StringMaker stringBuffer = new StringMaker();
        stringBuffer.append("GameFeature: ");
        stringBuffer.append(StringUtil.getInstance().toString(gameFeature));
        stringBuffer.append(" isFeature: ");
        stringBuffer.appendboolean(Features.getInstance().isFeature(gameFeature));
        stringBuffer.append(" isChanged: ");
        stringBuffer.appendboolean(isChanged);
        this.logUtil.putF(jstr(stringBuffer), this, "isChanged");
        return isChanged;
    }
    

    bool isChanged()
    {
        return this.changed;
    }
}

