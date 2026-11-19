/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2025 AllBinary 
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
module org_allbinary_business_advertisement_GameAdStateBase;

import jall;
static import org_allbinary_game_GameType;
static import org_allbinary_game_state_GameState;
static import org_allbinary_logic_communication_log_ForcedLogUtil;
static import org_allbinary_logic_util_event_AllBinaryEventObject;
static import org_allbinary_logic_util_event_EventStrings;
static import org_allbinary_business_advertisement_AdConfiguration;
static import org_allbinary_business_advertisement_Advertisements;

class GameAdStateBase : JObjectBase
{
    alias GameType = org_allbinary_game_GameType.GameType;
    alias GameState = org_allbinary_game_state_GameState.GameState;
    alias ForcedLogUtil = org_allbinary_logic_communication_log_ForcedLogUtil.ForcedLogUtil;
    alias AllBinaryEventObject = org_allbinary_logic_util_event_AllBinaryEventObject.AllBinaryEventObject;
    alias EventStrings = org_allbinary_logic_util_event_EventStrings.EventStrings;
    alias AdConfiguration = org_allbinary_business_advertisement_AdConfiguration.AdConfiguration;
    alias Advertisements = org_allbinary_business_advertisement_Advertisements.Advertisements;
    AdConfiguration adConfigurationP;
    Advertisements advertisementsP;
    bool okayToShowAdsP;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_GameAdStateBase()
{
    this.advertisementsP = new Advertisements();
}
    

    this(AdConfiguration adConfiguration)
    {
        this.jfields_GameAdStateBase();
        this.adConfigurationP = adConfiguration;
    }
    

    void initViewArray(JObject[] viewArray)
    {
    }
    

    void onStart(JObject anyType)
    {
        this.init_();
    }
    

    void init_()
    {
    }
    

    bool isShowingAtLocation(int location)
    {
        return false;
    }
    

    bool isShowingAt()
    {
        return false;
    }
    

    void show()
    {
    }
    

    void hide()
    {
    }
    

    void onEvent(AllBinaryEventObject eventObject)
    {
        ForcedLogUtil.log(EventStrings.getInstance().PERFORMANCE_MESSAGE, this);
    }
    

    void processAdState(GameState gameState, GameType gameType)
    {
    }
    

    void processPageAdState()
    {
    }
    

    void playingAdState()
    {
    }
    

    void playingAdStateWH(int width, int height)
    {
    }
    

    void notPlayingAdState()
    {
    }
    

    void setGameIsReady(bool gameIsReady)
    {
    }
    

    bool isGameIsReady()
    {
        return false;
    }
    

    Advertisements getAdvertisements()
    {
        return this.advertisementsP;
    }
    

    AdConfiguration getAdConfiguration()
    {
        return this.adConfigurationP;
    }
    

    bool isOkayToShowPageAd()
    {
        return false;
    }
    

    void setOkayToShowAds(bool okayToShowAds)
    {
        this.okayToShowAdsP = okayToShowAds;
    }
    

    bool isOkayToShowAds()
    {
        return this.okayToShowAdsP;
    }
    

    bool isEnabled()
    {
        return false;
    }
}

