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
module org_allbinary_android_input_motion_event_AnalogControllerConfigurationEventListenerInterface;

import jall;
static import org_allbinary_logic_util_event_EventListenerInterface;
static import org_allbinary_android_input_motion_event_AnalogControllerConfigurationEvent;

interface AnalogControllerConfigurationEventListenerInterface : JObject, org_allbinary_logic_util_event_EventListenerInterface.EventListenerInterface
{
    alias EventListenerInterface = org_allbinary_logic_util_event_EventListenerInterface.EventListenerInterface;
    alias AnalogControllerConfigurationEvent = org_allbinary_android_input_motion_event_AnalogControllerConfigurationEvent.AnalogControllerConfigurationEvent;
    void onAnalogControllerConfigurationEvent(AnalogControllerConfigurationEvent analogControllerConfigurationEvent);
}

