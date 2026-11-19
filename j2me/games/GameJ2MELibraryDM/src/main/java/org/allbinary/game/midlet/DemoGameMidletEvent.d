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
module org_allbinary_game_midlet_DemoGameMidletEvent;

import jall;
static import org_allbinary_logic_util_event_AllBinaryEventObject;
static import org_allbinary_game_midlet_DemoGameMidletState;

class DemoGameMidletEvent : org_allbinary_logic_util_event_AllBinaryEventObject.AllBinaryEventObject
{
    alias AllBinaryEventObject = org_allbinary_logic_util_event_AllBinaryEventObject.AllBinaryEventObject;
    alias DemoGameMidletState = org_allbinary_game_midlet_DemoGameMidletState.DemoGameMidletState;
    private DemoGameMidletState demoGameMidletState;
    

    this(JObject anyType, DemoGameMidletState demoGameMidletState)
    {
        super(anyType);
        this.demoGameMidletState = demoGameMidletState;
    }
    

    void init_(JObject anyType)
    {
        this.setSource(anyType);
    }
    

    void setDemoGameMidletState(DemoGameMidletState demoGameMidletState)
    {
        this.demoGameMidletState = demoGameMidletState;
    }
    

    DemoGameMidletState getDemoGameMidletState()
    {
        return this.demoGameMidletState;
    }
}

