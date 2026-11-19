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
module org_allbinary_game_tracking_TrackingEventFactory;

import jall;
static import org_allbinary_logic_util_event_AllBinaryEventObject;
static import org_allbinary_logic_util_event_AllBinaryEventObjectFactoryInterface;
static import org_allbinary_game_tracking_TrackingEvent;
static import org_allbinary_game_tracking_TrackingEventHandler;

class TrackingEventFactory : JObjectBase, org_allbinary_logic_util_event_AllBinaryEventObjectFactoryInterface.AllBinaryEventObjectFactoryInterface
{
    alias AllBinaryEventObject = org_allbinary_logic_util_event_AllBinaryEventObject.AllBinaryEventObject;
    alias AllBinaryEventObjectFactoryInterface = org_allbinary_logic_util_event_AllBinaryEventObjectFactoryInterface.AllBinaryEventObjectFactoryInterface;
    alias TrackingEvent = org_allbinary_game_tracking_TrackingEvent.TrackingEvent;
    alias TrackingEventHandler = org_allbinary_game_tracking_TrackingEventHandler.TrackingEventHandler;
    

    this()
    {
    }
    

    AllBinaryEventObject getInstance()
    {
        return new TrackingEvent(TrackingEventHandler.getInstance());
    }
}

