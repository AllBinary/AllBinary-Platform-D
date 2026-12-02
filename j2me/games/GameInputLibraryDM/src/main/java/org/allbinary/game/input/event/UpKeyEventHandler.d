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
module org_allbinary_game_input_event_UpKeyEventHandler;

import jall;
static import org_allbinary_game_input_LocalPlayerInputIdFactory;
static import org_allbinary_logic_util_event_EventListenerInterface;
static import org_allbinary_game_input_event_UpKeyEventHandlerBase;

class UpKeyEventHandler : org_allbinary_game_input_event_UpKeyEventHandlerBase.UpKeyEventHandlerBase
{
    alias LocalPlayerInputIdFactory = org_allbinary_game_input_LocalPlayerInputIdFactory.LocalPlayerInputIdFactory;
    alias EventListenerInterface = org_allbinary_logic_util_event_EventListenerInterface.EventListenerInterface;
    alias UpKeyEventHandlerBase = org_allbinary_game_input_event_UpKeyEventHandlerBase.UpKeyEventHandlerBase;
    private LocalPlayerInputIdFactory playerInputIdFactory;
    private static __gshared UpKeyEventHandler jcell_instance;
    private static ref UpKeyEventHandler instance() { jclinit(); return jcell_instance; }
    private static __gshared UpKeyEventHandlerBase[] jcell_instanceArray;
    private static ref UpKeyEventHandlerBase[] instanceArray() { jclinit(); return jcell_instanceArray; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new UpKeyEventHandler();
    jcell_instanceArray = jtyped(cast(UpKeyEventHandlerBase[])[new UpKeyEventHandlerBase(), new UpKeyEventHandlerBase(), new UpKeyEventHandlerBase(), new UpKeyEventHandlerBase(), new UpKeyEventHandlerBase(), new UpKeyEventHandlerBase()]);
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_UpKeyEventHandler()
{
    this.playerInputIdFactory = LocalPlayerInputIdFactory.getInstance();
}
    static if (__traits(hasMember, org_allbinary_game_input_event_UpKeyEventHandlerBase.UpKeyEventHandlerBase, "removeAllListeners") && __traits(getOverloads, org_allbinary_game_input_event_UpKeyEventHandlerBase.UpKeyEventHandlerBase, "removeAllListeners").length > 0) alias removeAllListeners = org_allbinary_game_input_event_UpKeyEventHandlerBase.UpKeyEventHandlerBase.removeAllListeners;
    static if (__traits(hasMember, org_allbinary_game_input_event_UpKeyEventHandlerBase.UpKeyEventHandlerBase, "removeListenerSingleThreaded") && __traits(getOverloads, org_allbinary_game_input_event_UpKeyEventHandlerBase.UpKeyEventHandlerBase, "removeListenerSingleThreaded").length > 0) alias removeListenerSingleThreaded = org_allbinary_game_input_event_UpKeyEventHandlerBase.UpKeyEventHandlerBase.removeListenerSingleThreaded;
    static if (__traits(hasMember, org_allbinary_game_input_event_UpKeyEventHandlerBase.UpKeyEventHandlerBase, "removeListener") && __traits(getOverloads, org_allbinary_game_input_event_UpKeyEventHandlerBase.UpKeyEventHandlerBase, "removeListener").length > 0) alias removeListener = org_allbinary_game_input_event_UpKeyEventHandlerBase.UpKeyEventHandlerBase.removeListener;
    

    static UpKeyEventHandler getInstance()
    {
        return UpKeyEventHandler.instance;
    }
    

    UpKeyEventHandlerBase getInstanceForDevice(int deviceId)
    {
        int playerInputId = this.playerInputIdFactory.getPlayerForDevice(deviceId);
        return UpKeyEventHandler.instanceArray[playerInputId];
    }
    

    UpKeyEventHandlerBase getInstanceForPlayer(int playerInputId)
    {
        return UpKeyEventHandler.instanceArray[playerInputId];
    }
    

    this()
    {
        this.jfields_UpKeyEventHandler();
    }
    

    override void removeAllListeners()
    {
        super.removeAllListeners();
        for (int index = cast(int) UpKeyEventHandler.instanceArray.length - 1; index >= 0; index--) {
            UpKeyEventHandler.instanceArray[index].removeAllListeners();
        }
    }
    

    override void removeListenerSingleThreaded(EventListenerInterface eventListenerInterface)
    {
        super.removeListenerSingleThreaded(eventListenerInterface);
        for (int index = cast(int) UpKeyEventHandler.instanceArray.length - 1; index >= 0; index--) {
            UpKeyEventHandler.instanceArray[index].removeListenerSingleThreaded(eventListenerInterface);
        }
    }
    

    override void removeListener(EventListenerInterface eventListenerInterface)
    {
        super.removeListener(eventListenerInterface);
        for (int index = cast(int) UpKeyEventHandler.instanceArray.length - 1; index >= 0; index--) {
            UpKeyEventHandler.instanceArray[index].removeListener(eventListenerInterface);
        }
    }
}

