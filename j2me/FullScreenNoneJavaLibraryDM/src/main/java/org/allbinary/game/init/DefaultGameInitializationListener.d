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
module org_allbinary_game_init_DefaultGameInitializationListener;

import jall;
static import org_allbinary_game_configuration_event_GameInitializedEvent;
static import org_allbinary_game_configuration_event_GameInitializedEventHandler;
static import org_allbinary_game_configuration_event_GameInitializedListenerInterface;
static import org_allbinary_game_resource_FeatureResourceInitializationUtil;
static import org_allbinary_graphics_threed_SWTJOGLProcessor;
static import org_allbinary_logic_communication_log_ForcedLogUtil;
static import org_allbinary_logic_communication_log_LogUtil;
static import org_allbinary_logic_util_event_AllBinaryEventObject;
static import org_allbinary_logic_util_event_EventStrings;
static import org_allbinary_string_CommonStrings;

class DefaultGameInitializationListener : JObjectBase, org_allbinary_game_configuration_event_GameInitializedListenerInterface.GameInitializedListenerInterface
{
    alias GameInitializedEvent = org_allbinary_game_configuration_event_GameInitializedEvent.GameInitializedEvent;
    alias GameInitializedEventHandler = org_allbinary_game_configuration_event_GameInitializedEventHandler.GameInitializedEventHandler;
    alias GameInitializedListenerInterface = org_allbinary_game_configuration_event_GameInitializedListenerInterface.GameInitializedListenerInterface;
    alias FeatureResourceInitializationUtil = org_allbinary_game_resource_FeatureResourceInitializationUtil.FeatureResourceInitializationUtil;
    alias SWTJOGLProcessor = org_allbinary_graphics_threed_SWTJOGLProcessor.SWTJOGLProcessor;
    alias ForcedLogUtil = org_allbinary_logic_communication_log_ForcedLogUtil.ForcedLogUtil;
    alias LogUtil = org_allbinary_logic_communication_log_LogUtil.LogUtil;
    alias AllBinaryEventObject = org_allbinary_logic_util_event_AllBinaryEventObject.AllBinaryEventObject;
    alias EventStrings = org_allbinary_logic_util_event_EventStrings.EventStrings;
    alias CommonStrings = org_allbinary_string_CommonStrings.CommonStrings;
    LogUtil logUtil;
    private SWTJOGLProcessor swtJOGLProcessor;
    bool firstTime = true;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_DefaultGameInitializationListener()
{
    this.logUtil = LogUtil.getInstance();
    this.swtJOGLProcessor = SWTJOGLProcessor.getInstance();
}
    

    this()
    {
        this.jfields_DefaultGameInitializationListener();
        GameInitializedEventHandler gameInitializedEventHandler = GameInitializedEventHandler.getInstance();
        gameInitializedEventHandler.removeAllListeners();
        gameInitializedEventHandler.addListenerInterface(jcast!(GameInitializedListenerInterface)(this));
    }
    

    void onEvent(AllBinaryEventObject eventObject)
    {
        ForcedLogUtil.log(EventStrings.getInstance().PERFORMANCE_MESSAGE, this);
    }
    

    void onGameInitialized(GameInitializedEvent gameInitializedEvent)
    {
        string ON_GAME_INITIALIZED = "onGameInitialized";
        CommonStrings commonStrings = CommonStrings.getInstance();
        try {
            this.logUtil.putF(commonStrings.START, this, ON_GAME_INITIALIZED);
            while (!this.swtJOGLProcessor.isHolderCreated()) {
                this.logUtil.putF(commonStrings.UPDATE, this, ON_GAME_INITIALIZED);
                Thread.sleep(20);
            }
            FeatureResourceInitializationUtil.getInstance().init_(gameInitializedEvent.getLevel());
            if (this.firstTime) {
                this.firstTime = false;
            } else {
                this.swtJOGLProcessor.onSurfaceChanged();
            }
        } catch (JException e) {
            this.logUtil.put(commonStrings.EXCEPTION, this, ON_GAME_INITIALIZED, e);
        }
    }
}

