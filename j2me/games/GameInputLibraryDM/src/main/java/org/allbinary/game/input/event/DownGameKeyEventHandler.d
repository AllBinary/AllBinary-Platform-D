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
module org_allbinary_game_input_event_DownGameKeyEventHandler;

import jall;
static import org_allbinary_game_input_LocalPlayerInputIdFactory;
static import org_allbinary_logic_util_event_EventListenerInterface;
static import org_allbinary_game_input_event_DownGameKeyEventHandlerBase;

class DownGameKeyEventHandler : org_allbinary_game_input_event_DownGameKeyEventHandlerBase.DownGameKeyEventHandlerBase
{
    alias LocalPlayerInputIdFactory = org_allbinary_game_input_LocalPlayerInputIdFactory.LocalPlayerInputIdFactory;
    alias EventListenerInterface = org_allbinary_logic_util_event_EventListenerInterface.EventListenerInterface;
    alias DownGameKeyEventHandlerBase = org_allbinary_game_input_event_DownGameKeyEventHandlerBase.DownGameKeyEventHandlerBase;
    private LocalPlayerInputIdFactory playerInputIdFactory;
    private static __gshared DownGameKeyEventHandler jcell_instance;
    private static ref DownGameKeyEventHandler instance() { jclinit(); return jcell_instance; }
    private static __gshared DownGameKeyEventHandlerBase[] jcell_instanceArray;
    private static ref DownGameKeyEventHandlerBase[] instanceArray() { jclinit(); return jcell_instanceArray; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new DownGameKeyEventHandler();
    jcell_instanceArray = jtyped(cast(DownGameKeyEventHandlerBase[])[new DownGameKeyEventHandlerBase(), new DownGameKeyEventHandlerBase(), new DownGameKeyEventHandlerBase(), new DownGameKeyEventHandlerBase(), new DownGameKeyEventHandlerBase(), new DownGameKeyEventHandlerBase()]);
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_DownGameKeyEventHandler()
{
    this.playerInputIdFactory = LocalPlayerInputIdFactory.getInstance();
}
    static if (__traits(hasMember, org_allbinary_game_input_event_DownGameKeyEventHandlerBase.DownGameKeyEventHandlerBase, "removeAllListeners") && __traits(getOverloads, org_allbinary_game_input_event_DownGameKeyEventHandlerBase.DownGameKeyEventHandlerBase, "removeAllListeners").length > 0) alias removeAllListeners = org_allbinary_game_input_event_DownGameKeyEventHandlerBase.DownGameKeyEventHandlerBase.removeAllListeners;
    static if (__traits(hasMember, org_allbinary_game_input_event_DownGameKeyEventHandlerBase.DownGameKeyEventHandlerBase, "removeListenerSingleThreaded") && __traits(getOverloads, org_allbinary_game_input_event_DownGameKeyEventHandlerBase.DownGameKeyEventHandlerBase, "removeListenerSingleThreaded").length > 0) alias removeListenerSingleThreaded = org_allbinary_game_input_event_DownGameKeyEventHandlerBase.DownGameKeyEventHandlerBase.removeListenerSingleThreaded;
    static if (__traits(hasMember, org_allbinary_game_input_event_DownGameKeyEventHandlerBase.DownGameKeyEventHandlerBase, "removeListener") && __traits(getOverloads, org_allbinary_game_input_event_DownGameKeyEventHandlerBase.DownGameKeyEventHandlerBase, "removeListener").length > 0) alias removeListener = org_allbinary_game_input_event_DownGameKeyEventHandlerBase.DownGameKeyEventHandlerBase.removeListener;
    

    static DownGameKeyEventHandler getInstance()
    {
        return DownGameKeyEventHandler.instance;
    }
    

    DownGameKeyEventHandlerBase getInstanceForDevice(int deviceId)
    {
        int playerInputId = this.playerInputIdFactory.getPlayerForDevice(deviceId);
        return DownGameKeyEventHandler.instanceArray[playerInputId];
    }
    

    DownGameKeyEventHandlerBase getInstanceForPlayer(int playerInputId)
    {
        return DownGameKeyEventHandler.instanceArray[playerInputId];
    }
    

    this()
    {
        this.jfields_DownGameKeyEventHandler();
    }
    

    override void removeAllListeners()
    {
        super.removeAllListeners();
        for (int index = cast(int) DownGameKeyEventHandler.instanceArray.length - 1; index >= 0; index--) {
            DownGameKeyEventHandler.instanceArray[index].removeAllListeners();
        }
    }
    

    override void removeListenerSingleThreaded(EventListenerInterface eventListenerInterface)
    {
        super.removeListenerSingleThreaded(eventListenerInterface);
        for (int index = cast(int) DownGameKeyEventHandler.instanceArray.length - 1; index >= 0; index--) {
            DownGameKeyEventHandler.instanceArray[index].removeListenerSingleThreaded(eventListenerInterface);
        }
    }
    

    override void removeListener(EventListenerInterface eventListenerInterface)
    {
        super.removeListener(eventListenerInterface);
        for (int index = cast(int) DownGameKeyEventHandler.instanceArray.length - 1; index >= 0; index--) {
            DownGameKeyEventHandler.instanceArray[index].removeListener(eventListenerInterface);
        }
    }
}

