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
module org_allbinary_game_identification_BasicGroupFactory;

import jall;
static import org_allbinary_logic_NullUtil;
static import org_allbinary_game_identification_Group;

class BasicGroupFactory : JObjectBase
{
    alias NullUtil = org_allbinary_logic_NullUtil.NullUtil;
    alias Group = org_allbinary_game_identification_Group.Group;
    string NAME = "GROUP_NAME";
    string NO_SUCH_GROUP = "No Such Group: ";
    Group GOOD;
    Group ENEMY;
    Group ENEMY_ON_LEVEL;
    Group NONE;
    Group[] GOOD_ARRAY;
    Group[] ENEMY_ARRAY;
    Group[] ENEMY_ON_LEVEL_ARRAY;
    Group[] NONE_ARRAY;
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
private void jfields_BasicGroupFactory()
{
    this.GOOD = new Group("Good Guys", cast(short) (0));
    this.ENEMY = new Group("Bad Guys", cast(short) (1));
    this.ENEMY_ON_LEVEL = new Group("Bad Guys on Level", cast(short) (2));
    this.NONE = new Group("Not On A Team", cast(short) (3));
    this.GOOD_ARRAY = jtyped(cast(Group[])[this.GOOD]);
    this.ENEMY_ARRAY = jtyped(cast(Group[])[this.ENEMY]);
    this.ENEMY_ON_LEVEL_ARRAY = jtyped(cast(Group[])[this.ENEMY, this.ENEMY_ON_LEVEL]);
    this.NONE_ARRAY = jtyped(cast(Group[])[this.NONE]);
}

this()
{
    this.jfields_BasicGroupFactory();
}
    

    static BasicGroupFactory getInstance()
    {
        if (BasicGroupFactory.instance is NullUtil.getInstance().NULL_OBJECT) {
            BasicGroupFactory.instance = new BasicGroupFactory();
        }
        return jcast!(BasicGroupFactory)(BasicGroupFactory.instance);
    }
}

