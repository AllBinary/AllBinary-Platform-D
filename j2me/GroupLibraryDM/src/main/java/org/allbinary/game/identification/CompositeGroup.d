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
module org_allbinary_game_identification_CompositeGroup;

import jall;
static import org_allbinary_logic_communication_log_LogUtil;
static import org_allbinary_logic_string_StringMaker;
static import org_allbinary_logic_string_StringUtil;
static import org_allbinary_string_CommonStrings;
static import org_allbinary_util_BasicArrayList;
static import org_allbinary_util_BasicArrayListD;
static import org_allbinary_game_identification_Group;
static import org_allbinary_game_identification_GroupCommonFactory;

class CompositeGroup : JObjectBase
{
    alias LogUtil = org_allbinary_logic_communication_log_LogUtil.LogUtil;
    alias StringMaker = org_allbinary_logic_string_StringMaker.StringMaker;
    alias StringUtil = org_allbinary_logic_string_StringUtil.StringUtil;
    alias CommonStrings = org_allbinary_string_CommonStrings.CommonStrings;
    alias BasicArrayList = org_allbinary_util_BasicArrayList.BasicArrayList;
    alias BasicArrayListD = org_allbinary_util_BasicArrayListD.BasicArrayListD;
    alias Group = org_allbinary_game_identification_Group.Group;
    alias GroupCommonFactory = org_allbinary_game_identification_GroupCommonFactory.GroupCommonFactory;
    LogUtil logUtil;
    private Group groupInterface;
    private BasicArrayList list;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_CompositeGroup()
{
    this.logUtil = LogUtil.getInstance();
    this.list = new BasicArrayListD();
}
    

    this(Group groupInterface)
    {
        this.jfields_CompositeGroup();
        this.groupInterface = groupInterface;
    }
    

    void clear()
    {
        this.list.clear();
    }
    

    void add(Group groupInterface)
    {
        CommonStrings commonStrings = CommonStrings.getInstance();
        GroupCommonFactory groupCommonFactory = GroupCommonFactory.getInstance();
        StringMaker stringBuffer = new StringMaker();
        stringBuffer.append(groupCommonFactory.ADDING_LABEL);
        stringBuffer.append(jstr(groupInterface));
        stringBuffer.append(groupCommonFactory.TO_LABEL);
        stringBuffer.append(StringUtil.getInstance().toString(this.groupInterface));
        this.logUtil.putF(jstr(stringBuffer), this, commonStrings.ADD);
        this.list.add(groupInterface);
    }
    

    bool isInGroup(Group groupInterface)
    {
        if (this.list.contains(groupInterface)) {
            return true;
        } else {
            return false;
        }
        return false;
    }
    

    Group getGroup()
    {
        return this.groupInterface;
    }
}

