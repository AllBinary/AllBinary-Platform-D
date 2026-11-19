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
module org_allbinary_game_input_mapping_event_InputMappingEvent;

import jall;
static import org_allbinary_game_input_mapping_InputToGameKeyMapping;
static import org_allbinary_logic_util_event_AllBinaryEventObject;

class InputMappingEvent : org_allbinary_logic_util_event_AllBinaryEventObject.AllBinaryEventObject
{
    alias InputToGameKeyMapping = org_allbinary_game_input_mapping_InputToGameKeyMapping.InputToGameKeyMapping;
    alias AllBinaryEventObject = org_allbinary_logic_util_event_AllBinaryEventObject.AllBinaryEventObject;
    private InputToGameKeyMapping inputToGameKeyMapping;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_InputMappingEvent()
{
    this.inputToGameKeyMapping = InputToGameKeyMapping.getNullInstance();
}
    

    this(JObject anyType)
    {
        super(anyType);
        this.jfields_InputMappingEvent();
    }
    

    void setInputToGameKeyMapping(InputToGameKeyMapping inputToGameKeyMapping)
    {
        this.inputToGameKeyMapping = inputToGameKeyMapping;
    }
    

    InputToGameKeyMapping getInputToGameKeyMapping()
    {
        return this.inputToGameKeyMapping;
    }
}

