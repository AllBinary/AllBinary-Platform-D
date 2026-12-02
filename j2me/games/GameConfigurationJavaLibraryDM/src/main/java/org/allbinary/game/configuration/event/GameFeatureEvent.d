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
module org_allbinary_game_configuration_event_GameFeatureEvent;

import jall;
static import org_allbinary_logic_util_event_AllBinaryEventObject;

class GameFeatureEvent : org_allbinary_logic_util_event_AllBinaryEventObject.AllBinaryEventObject
{
    alias AllBinaryEventObject = org_allbinary_logic_util_event_AllBinaryEventObject.AllBinaryEventObject;
    private string whatChanged;
    

    this(JObject anyType, string whatChanged)
    {
        super(anyType);
        this.whatChanged = whatChanged;
    }
    

    string getWhatChanged()
    {
        return this.whatChanged;
    }
    

    JObject getGameOption()
    {
        return jbox(this.getSource());
    }
}

