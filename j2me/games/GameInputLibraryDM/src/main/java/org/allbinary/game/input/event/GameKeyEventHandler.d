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
module org_allbinary_game_input_event_GameKeyEventHandler;

import jall;
static import org_allbinary_logic_communication_log_LogUtil;
static import org_allbinary_logic_util_event_EventListenerInterface;
static import org_allbinary_string_CommonStrings;
static import org_allbinary_game_input_event_PressGameKeyEventHandler;
static import org_allbinary_game_input_event_UpGameKeyEventHandler;
static import org_allbinary_game_input_event_DownGameKeyEventHandler;

class GameKeyEventHandler : JObjectBase
{
    alias LogUtil = org_allbinary_logic_communication_log_LogUtil.LogUtil;
    alias EventListenerInterface = org_allbinary_logic_util_event_EventListenerInterface.EventListenerInterface;
    alias CommonStrings = org_allbinary_string_CommonStrings.CommonStrings;
    alias PressGameKeyEventHandler = org_allbinary_game_input_event_PressGameKeyEventHandler.PressGameKeyEventHandler;
    alias UpGameKeyEventHandler = org_allbinary_game_input_event_UpGameKeyEventHandler.UpGameKeyEventHandler;
    alias DownGameKeyEventHandler = org_allbinary_game_input_event_DownGameKeyEventHandler.DownGameKeyEventHandler;
    LogUtil logUtil;
    private CommonStrings commonStrings;
    private PressGameKeyEventHandler pressGameKeyEventHandler;
    private UpGameKeyEventHandler upGameKeyEventHandler;
    private DownGameKeyEventHandler downGameKeyEventHandler;
    private static __gshared GameKeyEventHandler jcell_instance;
    private static ref GameKeyEventHandler instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new GameKeyEventHandler();
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_GameKeyEventHandler()
{
    this.logUtil = LogUtil.getInstance();
    this.commonStrings = CommonStrings.getInstance();
    this.pressGameKeyEventHandler = PressGameKeyEventHandler.getInstance();
    this.upGameKeyEventHandler = UpGameKeyEventHandler.getInstance();
    this.downGameKeyEventHandler = DownGameKeyEventHandler.getInstance();
}

this()
{
    this.jfields_GameKeyEventHandler();
}
    

    static GameKeyEventHandler getInstance()
    {
        return GameKeyEventHandler.instance;
    }
    

    void removeAllListeners()
    {
        this.pressGameKeyEventHandler.removeAllListeners();
        this.upGameKeyEventHandler.removeAllListeners();
        this.downGameKeyEventHandler.removeAllListeners();
    }
    

    void addListenerForPlayer(EventListenerInterface eventListenerInterface, int playerInputId)
    {
        this.logUtil.putF(jstr(eventListenerInterface), this, this.commonStrings.ADD_LISTENER);
        this.pressGameKeyEventHandler.addListenerSingleThreaded(eventListenerInterface);
        this.upGameKeyEventHandler.getInstanceForPlayer(playerInputId).addListenerSingleThreaded(eventListenerInterface);
        this.downGameKeyEventHandler.getInstanceForPlayer(playerInputId).addListenerSingleThreaded(eventListenerInterface);
    }
    

    void addListener(EventListenerInterface eventListenerInterface)
    {
        this.logUtil.putF(jstr(eventListenerInterface), this, this.commonStrings.ADD_LISTENER);
        this.pressGameKeyEventHandler.addListenerSingleThreaded(eventListenerInterface);
        this.upGameKeyEventHandler.addListenerSingleThreaded(eventListenerInterface);
        this.downGameKeyEventHandler.addListenerSingleThreaded(eventListenerInterface);
    }
    

    void removeListener(EventListenerInterface eventListenerInterface)
    {
        this.logUtil.putF(jstr(eventListenerInterface), this, this.commonStrings.REMOVE_LISTENER);
        this.pressGameKeyEventHandler.removeListenerSingleThreaded(eventListenerInterface);
        this.upGameKeyEventHandler.removeListenerSingleThreaded(eventListenerInterface);
        this.downGameKeyEventHandler.removeListenerSingleThreaded(eventListenerInterface);
    }
}

