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
module org_allbinary_game_input_event_UpGameKeyEventHandler;

import jall;
static import org_allbinary_game_input_LocalPlayerInputIdFactory;
static import org_allbinary_logic_util_event_EventListenerInterface;
static import org_allbinary_game_input_event_UpGameKeyEventHandlerBase;

class UpGameKeyEventHandler : org_allbinary_game_input_event_UpGameKeyEventHandlerBase.UpGameKeyEventHandlerBase
{
    alias LocalPlayerInputIdFactory = org_allbinary_game_input_LocalPlayerInputIdFactory.LocalPlayerInputIdFactory;
    alias EventListenerInterface = org_allbinary_logic_util_event_EventListenerInterface.EventListenerInterface;
    alias UpGameKeyEventHandlerBase = org_allbinary_game_input_event_UpGameKeyEventHandlerBase.UpGameKeyEventHandlerBase;
    private LocalPlayerInputIdFactory playerInputIdFactory;
    private static __gshared UpGameKeyEventHandler jcell_instance;
    private static ref UpGameKeyEventHandler instance() { jclinit(); return jcell_instance; }
    private static __gshared UpGameKeyEventHandlerBase[] jcell_instanceArray;
    private static ref UpGameKeyEventHandlerBase[] instanceArray() { jclinit(); return jcell_instanceArray; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new UpGameKeyEventHandler();
    jcell_instanceArray = jtyped(cast(UpGameKeyEventHandlerBase[])[new UpGameKeyEventHandlerBase(), new UpGameKeyEventHandlerBase(), new UpGameKeyEventHandlerBase(), new UpGameKeyEventHandlerBase(), new UpGameKeyEventHandlerBase(), new UpGameKeyEventHandlerBase()]);
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_UpGameKeyEventHandler()
{
    this.playerInputIdFactory = LocalPlayerInputIdFactory.getInstance();
}
    static if (__traits(hasMember, org_allbinary_game_input_event_UpGameKeyEventHandlerBase.UpGameKeyEventHandlerBase, "removeAllListeners") && __traits(getOverloads, org_allbinary_game_input_event_UpGameKeyEventHandlerBase.UpGameKeyEventHandlerBase, "removeAllListeners").length > 0) alias removeAllListeners = org_allbinary_game_input_event_UpGameKeyEventHandlerBase.UpGameKeyEventHandlerBase.removeAllListeners;
    static if (__traits(hasMember, org_allbinary_game_input_event_UpGameKeyEventHandlerBase.UpGameKeyEventHandlerBase, "removeListenerSingleThreaded") && __traits(getOverloads, org_allbinary_game_input_event_UpGameKeyEventHandlerBase.UpGameKeyEventHandlerBase, "removeListenerSingleThreaded").length > 0) alias removeListenerSingleThreaded = org_allbinary_game_input_event_UpGameKeyEventHandlerBase.UpGameKeyEventHandlerBase.removeListenerSingleThreaded;
    static if (__traits(hasMember, org_allbinary_game_input_event_UpGameKeyEventHandlerBase.UpGameKeyEventHandlerBase, "removeListener") && __traits(getOverloads, org_allbinary_game_input_event_UpGameKeyEventHandlerBase.UpGameKeyEventHandlerBase, "removeListener").length > 0) alias removeListener = org_allbinary_game_input_event_UpGameKeyEventHandlerBase.UpGameKeyEventHandlerBase.removeListener;
    

    static UpGameKeyEventHandler getInstance()
    {
        return UpGameKeyEventHandler.instance;
    }
    

    UpGameKeyEventHandlerBase getInstanceForDevice(int deviceId)
    {
        int playerInputId = this.playerInputIdFactory.getPlayerForDevice(deviceId);
        return UpGameKeyEventHandler.instanceArray[playerInputId];
    }
    

    UpGameKeyEventHandlerBase getInstanceForPlayer(int playerInputId)
    {
        return UpGameKeyEventHandler.instanceArray[playerInputId];
    }
    

    this()
    {
        this.jfields_UpGameKeyEventHandler();
    }
    

    override void removeAllListeners()
    {
        super.removeAllListeners();
        for (int index = cast(int) UpGameKeyEventHandler.instanceArray.length - 1; index >= 0; index--) {
            UpGameKeyEventHandler.instanceArray[index].removeAllListeners();
        }
    }
    

    override void removeListenerSingleThreaded(EventListenerInterface eventListenerInterface)
    {
        super.removeListenerSingleThreaded(eventListenerInterface);
        for (int index = cast(int) UpGameKeyEventHandler.instanceArray.length - 1; index >= 0; index--) {
            UpGameKeyEventHandler.instanceArray[index].removeListenerSingleThreaded(eventListenerInterface);
        }
    }
    

    override void removeListener(EventListenerInterface eventListenerInterface)
    {
        super.removeListener(eventListenerInterface);
        for (int index = cast(int) UpGameKeyEventHandler.instanceArray.length - 1; index >= 0; index--) {
            UpGameKeyEventHandler.instanceArray[index].removeListener(eventListenerInterface);
        }
    }
}

