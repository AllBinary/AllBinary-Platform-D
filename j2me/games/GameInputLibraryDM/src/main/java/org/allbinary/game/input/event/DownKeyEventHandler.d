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
module org_allbinary_game_input_event_DownKeyEventHandler;

import jall;
static import org_allbinary_game_input_LocalPlayerInputIdFactory;
static import org_allbinary_logic_util_event_EventListenerInterface;
static import org_allbinary_game_input_event_DownKeyEventHandlerBase;

class DownKeyEventHandler : org_allbinary_game_input_event_DownKeyEventHandlerBase.DownKeyEventHandlerBase
{
    alias LocalPlayerInputIdFactory = org_allbinary_game_input_LocalPlayerInputIdFactory.LocalPlayerInputIdFactory;
    alias EventListenerInterface = org_allbinary_logic_util_event_EventListenerInterface.EventListenerInterface;
    alias DownKeyEventHandlerBase = org_allbinary_game_input_event_DownKeyEventHandlerBase.DownKeyEventHandlerBase;
    private LocalPlayerInputIdFactory playerInputIdFactory;
    private static __gshared DownKeyEventHandler jcell_instance;
    private static ref DownKeyEventHandler instance() { jclinit(); return jcell_instance; }
    private static __gshared DownKeyEventHandlerBase[] jcell_instanceArray;
    private static ref DownKeyEventHandlerBase[] instanceArray() { jclinit(); return jcell_instanceArray; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new DownKeyEventHandler();
    jcell_instanceArray = jtyped(cast(DownKeyEventHandlerBase[])[new DownKeyEventHandlerBase(), new DownKeyEventHandlerBase(), new DownKeyEventHandlerBase(), new DownKeyEventHandlerBase(), new DownKeyEventHandlerBase(), new DownKeyEventHandlerBase()]);
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_DownKeyEventHandler()
{
    this.playerInputIdFactory = LocalPlayerInputIdFactory.getInstance();
}
    static if (__traits(hasMember, org_allbinary_game_input_event_DownKeyEventHandlerBase.DownKeyEventHandlerBase, "removeAllListeners") && __traits(getOverloads, org_allbinary_game_input_event_DownKeyEventHandlerBase.DownKeyEventHandlerBase, "removeAllListeners").length > 0) alias removeAllListeners = org_allbinary_game_input_event_DownKeyEventHandlerBase.DownKeyEventHandlerBase.removeAllListeners;
    static if (__traits(hasMember, org_allbinary_game_input_event_DownKeyEventHandlerBase.DownKeyEventHandlerBase, "removeListenerSingleThreaded") && __traits(getOverloads, org_allbinary_game_input_event_DownKeyEventHandlerBase.DownKeyEventHandlerBase, "removeListenerSingleThreaded").length > 0) alias removeListenerSingleThreaded = org_allbinary_game_input_event_DownKeyEventHandlerBase.DownKeyEventHandlerBase.removeListenerSingleThreaded;
    static if (__traits(hasMember, org_allbinary_game_input_event_DownKeyEventHandlerBase.DownKeyEventHandlerBase, "removeListener") && __traits(getOverloads, org_allbinary_game_input_event_DownKeyEventHandlerBase.DownKeyEventHandlerBase, "removeListener").length > 0) alias removeListener = org_allbinary_game_input_event_DownKeyEventHandlerBase.DownKeyEventHandlerBase.removeListener;
    

    static DownKeyEventHandler getInstance()
    {
        return DownKeyEventHandler.instance;
    }
    

    DownKeyEventHandlerBase getInstanceForDevice(int deviceId)
    {
        int playerInputId = this.playerInputIdFactory.getPlayerForDevice(deviceId);
        return DownKeyEventHandler.instanceArray[playerInputId];
    }
    

    DownKeyEventHandlerBase getInstanceForPlayer(int playerInputId)
    {
        return DownKeyEventHandler.instanceArray[playerInputId];
    }
    

    this()
    {
        this.jfields_DownKeyEventHandler();
    }
    

    override void removeAllListeners()
    {
        super.removeAllListeners();
        for (int index = cast(int) DownKeyEventHandler.instanceArray.length - 1; index >= 0; index--) {
            DownKeyEventHandler.instanceArray[index].removeAllListeners();
        }
    }
    

    override void removeListenerSingleThreaded(EventListenerInterface eventListenerInterface)
    {
        super.removeListenerSingleThreaded(eventListenerInterface);
        for (int index = cast(int) DownKeyEventHandler.instanceArray.length - 1; index >= 0; index--) {
            DownKeyEventHandler.instanceArray[index].removeListenerSingleThreaded(eventListenerInterface);
        }
    }
    

    override void removeListener(EventListenerInterface eventListenerInterface)
    {
        super.removeListener(eventListenerInterface);
        for (int index = cast(int) DownKeyEventHandler.instanceArray.length - 1; index >= 0; index--) {
            DownKeyEventHandler.instanceArray[index].removeListener(eventListenerInterface);
        }
    }
}

