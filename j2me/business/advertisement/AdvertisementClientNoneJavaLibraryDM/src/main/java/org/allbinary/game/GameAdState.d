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
module org_allbinary_game_GameAdState;

import jall;
static import org_allbinary_business_advertisement_GameAdStateBase;
static import org_allbinary_business_advertisement_AdConfiguration;
static import org_allbinary_input_event_VirtualKeyboardEvent;
static import org_allbinary_input_event_VirtualKeyboardEventHandler;
static import org_allbinary_input_event_VirtualKeyboardEventListenerInterface;
static import org_allbinary_logic_util_event_AllBinaryEventObject;

class GameAdState : org_allbinary_business_advertisement_GameAdStateBase.GameAdStateBase, org_allbinary_input_event_VirtualKeyboardEventListenerInterface.VirtualKeyboardEventListenerInterface
{
    alias GameAdStateBase = org_allbinary_business_advertisement_GameAdStateBase.GameAdStateBase;
    alias AdConfiguration = org_allbinary_business_advertisement_AdConfiguration.AdConfiguration;
    alias VirtualKeyboardEvent = org_allbinary_input_event_VirtualKeyboardEvent.VirtualKeyboardEvent;
    alias VirtualKeyboardEventHandler = org_allbinary_input_event_VirtualKeyboardEventHandler.VirtualKeyboardEventHandler;
    alias VirtualKeyboardEventListenerInterface = org_allbinary_input_event_VirtualKeyboardEventListenerInterface.VirtualKeyboardEventListenerInterface;
    alias AllBinaryEventObject = org_allbinary_logic_util_event_AllBinaryEventObject.AllBinaryEventObject;
    static if (__traits(hasMember, org_allbinary_business_advertisement_GameAdStateBase.GameAdStateBase, "onEvent") && __traits(getOverloads, org_allbinary_business_advertisement_GameAdStateBase.GameAdStateBase, "onEvent").length > 0) alias onEvent = org_allbinary_business_advertisement_GameAdStateBase.GameAdStateBase.onEvent;
    

    this(AdConfiguration adConfiguration)
    {
        super(adConfiguration);
        VirtualKeyboardEventHandler.getInstance().addListenerInterface(this);
    }
    

    void onVirtualKeyboardEvent(VirtualKeyboardEvent virtualKeyboardEvent)
    {
    }
    

    override void onEvent(AllBinaryEventObject eventObject)
    {
        super.onEvent(eventObject);
    }
}

