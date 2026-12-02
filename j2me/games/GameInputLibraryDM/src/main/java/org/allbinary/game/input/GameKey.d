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
module org_allbinary_game_input_GameKey;

import jall;
static import org_allbinary_logic_string_StringMaker;
static import org_allbinary_logic_string_StringUtil;
static import org_allbinary_game_input_Input;

class GameKey : org_allbinary_game_input_Input.Input
{
    alias StringMaker = org_allbinary_logic_string_StringMaker.StringMaker;
    alias StringUtil = org_allbinary_logic_string_StringUtil.StringUtil;
    alias Input = org_allbinary_game_input_Input.Input;
    private static __gshared GameKey jcell_NULL_GAME_KEY;
    static ref GameKey NULL_GAME_KEY() { jclinit(); return jcell_NULL_GAME_KEY; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_NULL_GAME_KEY = new GameKey(-1, StringUtil.getInstance().NULL_STRING);
}
    static if (__traits(hasMember, org_allbinary_game_input_Input.Input, "toString") && __traits(getOverloads, org_allbinary_game_input_Input.Input, "toString").length > 0) alias toString = org_allbinary_game_input_Input.Input.toString;
    

    this(int key, string name)
    {
        super(key, name);
    }
    

    override string toString()
    {
        return jstr(new StringMaker().append("GameKey ").append(super.toString()));
    }
}

