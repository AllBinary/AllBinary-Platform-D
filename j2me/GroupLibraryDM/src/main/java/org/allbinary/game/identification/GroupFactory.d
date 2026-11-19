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
module org_allbinary_game_identification_GroupFactory;

import jall;
static import org_allbinary_logic_communication_log_LogUtil;
static import org_allbinary_logic_string_StringMaker;
static import org_allbinary_logic_string_StringUtil;
static import org_allbinary_util_BasicArrayList;
static import org_allbinary_util_BasicArrayListD;
static import org_allbinary_game_identification_Group;

class GroupFactory : JObjectBase
{
    alias LogUtil = org_allbinary_logic_communication_log_LogUtil.LogUtil;
    alias StringMaker = org_allbinary_logic_string_StringMaker.StringMaker;
    alias StringUtil = org_allbinary_logic_string_StringUtil.StringUtil;
    alias BasicArrayList = org_allbinary_util_BasicArrayList.BasicArrayList;
    alias BasicArrayListD = org_allbinary_util_BasicArrayListD.BasicArrayListD;
    alias Group = org_allbinary_game_identification_Group.Group;
    LogUtil logUtil;
    Group[] NULL_GROUP_ARRAY;
    private BasicArrayList list;
    private int index = 0;
    private static __gshared GroupFactory jcell_instance;
    private static ref GroupFactory instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new GroupFactory();
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_GroupFactory()
{
    this.logUtil = LogUtil.getInstance();
    this.NULL_GROUP_ARRAY = new Group[](0);
    this.list = new BasicArrayListD();
}

this()
{
    this.jfields_GroupFactory();
}
    

    static GroupFactory getInstance()
    {
        return GroupFactory.instance;
    }
    

    Group getNextGroup()
    {
        Group group = jcast!(Group)(this.list.objectArray[this.index]);
        this.index++;
        return group;
    }
    

    Group getNextGroupByName(string name)
    {
        Group group = this.getNextGroup();
        group.setName(name);
        return group;
    }
    

    void init_(short groups, string[] nameArray)
    {
        StringMaker stringMaker = new StringMaker();
        StringUtil stringUtil = StringUtil.getInstance();
        string TEAM = "Team ";
        this.list.clear();
        this.index = 0;
        int size = this.list.size();
        string name;
        while (size < cast(int) (groups)) {
            name = stringUtil.EMPTY_STRING;
            if (size < cast(int) nameArray.length) {
                name = nameArray[size];
            } else {
                stringMaker.delete_(0, stringMaker.length());
                name = jstr(stringMaker.append(TEAM).appendint(size));
            }
            this.list.add(new Group(name, cast(short) ((size + 3))));
            size++;
        }
    }
}

