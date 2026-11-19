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
module org_allbinary_game_input_GameInput;

import jall;
static import org_allbinary_game_configuration_feature_Features;
static import org_allbinary_game_configuration_feature_InputFeatureFactory;
static import org_allbinary_game_input_event_GameKeyEvent;
static import org_allbinary_logic_communication_log_LogUtil;
static import org_allbinary_string_CommonStrings;
static import org_allbinary_util_BasicArrayList;

class GameInput : JObjectBase
{
    alias Features = org_allbinary_game_configuration_feature_Features.Features;
    alias InputFeatureFactory = org_allbinary_game_configuration_feature_InputFeatureFactory.InputFeatureFactory;
    alias GameKeyEvent = org_allbinary_game_input_event_GameKeyEvent.GameKeyEvent;
    alias LogUtil = org_allbinary_logic_communication_log_LogUtil.LogUtil;
    alias CommonStrings = org_allbinary_string_CommonStrings.CommonStrings;
    alias BasicArrayList = org_allbinary_util_BasicArrayList.BasicArrayList;
    LogUtil logUtil;
    CommonStrings commonStrings;
    private BasicArrayList gameKeyEventList;
    private BasicArrayList removalGameKeyEventList;
    bool isRemoveDuplicateKeyPresses;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_GameInput()
{
    this.logUtil = LogUtil.getInstance();
    this.commonStrings = CommonStrings.getInstance();
}
    

    this(BasicArrayList gameKeyEventList, BasicArrayList removalGameKeyEventList)
    {
        this.jfields_GameInput();
        this.gameKeyEventList = gameKeyEventList;
        this.removalGameKeyEventList = removalGameKeyEventList;
        this.isRemoveDuplicateKeyPresses = Features.getInstance().isFeature(InputFeatureFactory.getInstance().REMOVE_DUPLICATE_KEY_PRESSES);
    }
    

    void add(GameKeyEvent gameKeyEvent)
    {
        if (this.isRemoveDuplicateKeyPresses && this.gameKeyEventList.contains(gameKeyEvent)) {
            return;
        }
        if (gameKeyEvent !is null) {
            this.gameKeyEventList.add(gameKeyEvent);
        } else {
            this.logUtil.putF("Danger Passed Null GameKeyEvent", this, this.commonStrings.ADD);
        }
    }
    

    void addForRemoval(GameKeyEvent gameKeyEvent)
    {
        this.removalGameKeyEventList.add(gameKeyEvent);
    }
    

    bool isForRemoval(GameKeyEvent gameKeyEvent)
    {
        return this.removalGameKeyEventList.contains(gameKeyEvent);
    }
    

    void clear()
    {
        this.gameKeyEventList.clear();
    }
    

    void removeNonAIInputGameKeyEvents()
    {
        BasicArrayList list = this.gameKeyEventList;
        GameKeyEvent gameKeyEvent;
        for (int index = list.size(); --index >= 0; ) {
            gameKeyEvent = jcast!(GameKeyEvent)(list.objectArray[index]);
            if (gameKeyEvent.getSourceId() != 1) {
                list.removeAt(index);
            }
        }
    }
    

    void update()
    {
        BasicArrayList removeList = this.removalGameKeyEventList;
        BasicArrayList list = this.gameKeyEventList;
        int size = removeList.size();
        for (int index = 0; index < size; index++) {
            JObject anyType = removeList.objectArray[index];
            for (int index2 = list.size(); --index2 >= 0; ) {
                if (list.objectArray[index2] is anyType) {
                    list.removeAt(index2);
                }
            }
        }
        removeList.clear();
    }
    

    BasicArrayList getRemovalGameKeyEventList()
    {
        return this.removalGameKeyEventList;
    }
    

    BasicArrayList getGameKeyEventList()
    {
        return this.gameKeyEventList;
    }
}

