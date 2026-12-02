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
module org_allbinary_game_input_PCGameKey;

import jall;
static import org_allbinary_logic_string_StringUtil;
static import org_allbinary_game_input_Input;
static import org_allbinary_game_input_InputFactory;

class PCGameKey : org_allbinary_game_input_Input.Input
{
    alias StringUtil = org_allbinary_logic_string_StringUtil.StringUtil;
    alias Input = org_allbinary_game_input_Input.Input;
    alias InputFactory = org_allbinary_game_input_InputFactory.InputFactory;
    static if (__traits(hasMember, org_allbinary_game_input_Input.Input, "toString") && __traits(getOverloads, org_allbinary_game_input_Input.Input, "toString").length > 0) alias toString = org_allbinary_game_input_Input.Input.toString;
    

    this(int keyCode, string name)
    {
        super(keyCode, name);
        int id = this.getId();
        if (id >= 0) {
            InputFactory.getInstance().add(id, this);
        }
    }
    

    override string toString()
    {
        return "PCGameKey: " ~ super.toString();
    }
    

    static string getString(int keyCode)
    {
        Input input = InputFactory.getInstance().getInstanceById(keyCode);
        if (input !is null) {
            return input.getName();
        } else {
            return StringUtil.getInstance().EMPTY_STRING;
        }
        return null;
    }
}

