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
module org_allbinary_game_PlayerType;

import jall;
static import org_allbinary_logic_string_StringUtil;

class PlayerType : JObjectBase
{
    alias StringUtil = org_allbinary_logic_string_StringUtil.StringUtil;
    private int id;
    private string name;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_PlayerType()
{
    this.name = StringUtil.getInstance().EMPTY_STRING;
}
    

    this(string name, int value)
    {
        this.jfields_PlayerType();
        this.name = name;
        this.id = value;
    }
    

    int getId()
    {
        return this.id;
    }
    

    string getName()
    {
        return this.name;
    }
    

    override string toString()
    {
        return this.getName();
    }
}

