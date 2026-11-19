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
module org_allbinary_game_input_Input;

import jall;
static import org_allbinary_logic_string_StringMaker;
static import org_allbinary_logic_string_StringUtil;

class Input : JObjectBase
{
    alias StringMaker = org_allbinary_logic_string_StringMaker.StringMaker;
    alias StringUtil = org_allbinary_logic_string_StringUtil.StringUtil;
    private int id;
    private string name;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_Input()
{
    this.name = StringUtil.getInstance().EMPTY_STRING;
}
    

    this(int id, string name)
    {
        this.jfields_Input();
        this.setId(id);
        this.setName(name);
    }
    

    int getId()
    {
        return this.id;
    }
    

    private void setId(int key)
    {
        this.id = key;
    }
    

    string getName()
    {
        return this.name;
    }
    

    private void setName(string keyName)
    {
        this.name = keyName;
    }
    

    override string toString()
    {
        StringMaker stringBuffer = new StringMaker();
        stringBuffer.append("Name: ");
        stringBuffer.append(this.getName());
        stringBuffer.append(" Id: ");
        stringBuffer.appendint(this.getId());
        return jstr(stringBuffer);
    }
}

