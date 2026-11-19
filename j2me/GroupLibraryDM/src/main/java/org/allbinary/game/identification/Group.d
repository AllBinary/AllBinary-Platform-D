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
module org_allbinary_game_identification_Group;

import jall;
static import org_allbinary_logic_string_StringMaker;
static import org_allbinary_logic_string_StringUtil;
static import org_allbinary_game_identification_GroupInterface;
static import org_allbinary_game_identification_GroupCommonFactory;

class Group : JObjectBase, org_allbinary_game_identification_GroupInterface.GroupInterface
{
    alias StringMaker = org_allbinary_logic_string_StringMaker.StringMaker;
    alias StringUtil = org_allbinary_logic_string_StringUtil.StringUtil;
    alias GroupInterface = org_allbinary_game_identification_GroupInterface.GroupInterface;
    alias GroupCommonFactory = org_allbinary_game_identification_GroupCommonFactory.GroupCommonFactory;
    private string name;
    private short teamId;
    private string string_;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_Group()
{
    this.name = StringUtil.getInstance().EMPTY_STRING;
    this.string_ = StringUtil.getInstance().EMPTY_STRING;
}
    

    this(string teamName, short teamId)
    {
        this.jfields_Group();
        this.teamId = teamId;
        this.setName(teamName);
    }
    

    string getGroupName()
    {
        return this.name;
    }
    

    void setName(string name)
    {
        this.name = name;
        GroupCommonFactory groupCommonFactory = GroupCommonFactory.getInstance();
        StringMaker stringBuffer = new StringMaker();
        stringBuffer.append(groupCommonFactory.GROUP_NAME_LABEL);
        stringBuffer.append(this.name);
        stringBuffer.append(groupCommonFactory.ID_LABEL);
        stringBuffer.appendshort(this.teamId);
        this.string_ = jstr(stringBuffer);
    }
    

    short getGroupId()
    {
        return this.teamId;
    }
    

    override string toString()
    {
        return this.string_;
    }
}

