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
module org_allbinary_game_configuration_feature_GameFeatureChoiceGroups;

import jall;
static import org_allbinary_logic_StdUtil;
static import org_allbinary_util_ABHashtable;
static import org_allbinary_util_BasicArrayList;

class GameFeatureChoiceGroups : JObjectBase
{
    alias StdUtil = org_allbinary_logic_StdUtil.StdUtil;
    alias ABHashtable = org_allbinary_util_ABHashtable.ABHashtable;
    alias BasicArrayList = org_allbinary_util_BasicArrayList.BasicArrayList;
    private ABHashtable hashtable;
    private static __gshared GameFeatureChoiceGroups jcell_gameFeatureChoiceGroupsExclusive;
    private static ref GameFeatureChoiceGroups gameFeatureChoiceGroupsExclusive() { jclinit(); return jcell_gameFeatureChoiceGroupsExclusive; }
    private static __gshared GameFeatureChoiceGroups jcell_gameFeatureChoiceGroupsMultiple;
    private static ref GameFeatureChoiceGroups gameFeatureChoiceGroupsMultiple() { jclinit(); return jcell_gameFeatureChoiceGroupsMultiple; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_gameFeatureChoiceGroupsExclusive = new GameFeatureChoiceGroups();
    jcell_gameFeatureChoiceGroupsMultiple = new GameFeatureChoiceGroups();
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_GameFeatureChoiceGroups()
{
    this.hashtable = StdUtil.getInstance().createHashtable();
}
    

    this()
    {
        this.jfields_GameFeatureChoiceGroups();
    }
    

    static GameFeatureChoiceGroups getExclusiveInstance()
    {
        return GameFeatureChoiceGroups.gameFeatureChoiceGroupsExclusive;
    }
    

    static GameFeatureChoiceGroups getMultipleInstance()
    {
        return GameFeatureChoiceGroups.gameFeatureChoiceGroupsMultiple;
    }
    

    ABHashtable get()
    {
        return this.hashtable;
    }
    

    void add(string name, BasicArrayList list)
    {
        this.hashtable.put(name, list);
    }
}

