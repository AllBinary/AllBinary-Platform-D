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
module org_allbinary_game_input_J2MEGameKey;

import jall;
static import org_allbinary_logic_string_StringMaker;
static import org_allbinary_logic_string_StringUtil;
static import org_allbinary_game_input_Input;
static import org_allbinary_game_input_InputFactory;

class J2MEGameKey : org_allbinary_game_input_Input.Input
{
    alias StringMaker = org_allbinary_logic_string_StringMaker.StringMaker;
    alias StringUtil = org_allbinary_logic_string_StringUtil.StringUtil;
    alias Input = org_allbinary_game_input_Input.Input;
    alias InputFactory = org_allbinary_game_input_InputFactory.InputFactory;
    static if (__traits(hasMember, org_allbinary_game_input_Input.Input, "toString") && __traits(getOverloads, org_allbinary_game_input_Input.Input, "toString").length > 0) alias toString = org_allbinary_game_input_Input.Input.toString;
    

    this(int key, string keyName)
    {
        super(key, keyName);
        int id = this.getId();
        if (id >= 0) {
            InputFactory inputFactory = InputFactory.getInstance();
            inputFactory.add(id, this);
        }
    }
    

    override string toString()
    {
        return jstr(new StringMaker().append("J2MEGameKey: ").append(super.toString()));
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

