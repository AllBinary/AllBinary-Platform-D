/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2025 AllBinary 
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
module org_allbinary_game_identification_GroupCommonFactory;

import jall;
static import org_allbinary_logic_NullUtil;
static import org_allbinary_logic_math_SmallIntegerSingletonFactory;

class GroupCommonFactory : JObjectBase
{
    alias NullUtil = org_allbinary_logic_NullUtil.NullUtil;
    alias SmallIntegerSingletonFactory = org_allbinary_logic_math_SmallIntegerSingletonFactory.SmallIntegerSingletonFactory;
    Integer ID;
    string GROUP_NAME_LABEL = "Group Name: ";
    string ID_LABEL = " Id: ";
    string ADDING_LABEL = "Adding: ";
    string TO_LABEL = " to: ";
    private static __gshared JObject jcell_instance;
    private static ref JObject instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = NullUtil.getInstance().NULL_OBJECT;
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_GroupCommonFactory()
{
    this.ID = SmallIntegerSingletonFactory.getInstance().getAt(10);
}

this()
{
    this.jfields_GroupCommonFactory();
}
    

    static GroupCommonFactory getInstance()
    {
        if (GroupCommonFactory.instance is NullUtil.getInstance().NULL_OBJECT) {
            GroupCommonFactory.instance = new GroupCommonFactory();
        }
        return jcast!(GroupCommonFactory)(GroupCommonFactory.instance);
    }
}

