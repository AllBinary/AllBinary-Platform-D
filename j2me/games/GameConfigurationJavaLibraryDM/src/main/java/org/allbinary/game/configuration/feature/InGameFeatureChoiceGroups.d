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
module org_allbinary_game_configuration_feature_InGameFeatureChoiceGroups;

import jall;
static import org_allbinary_logic_StdUtil;
static import org_allbinary_util_ABHashtable;
static import org_allbinary_util_BasicArrayList;

class InGameFeatureChoiceGroups : JObjectBase
{
    alias StdUtil = org_allbinary_logic_StdUtil.StdUtil;
    alias ABHashtable = org_allbinary_util_ABHashtable.ABHashtable;
    alias BasicArrayList = org_allbinary_util_BasicArrayList.BasicArrayList;
    private ABHashtable hashtable;
    private static __gshared InGameFeatureChoiceGroups jcell_gameFeatureChoiceGroupsExclusive;
    private static ref InGameFeatureChoiceGroups gameFeatureChoiceGroupsExclusive() { jclinit(); return jcell_gameFeatureChoiceGroupsExclusive; }
    private static __gshared InGameFeatureChoiceGroups jcell_gameFeatureChoiceGroupsMultiple;
    private static ref InGameFeatureChoiceGroups gameFeatureChoiceGroupsMultiple() { jclinit(); return jcell_gameFeatureChoiceGroupsMultiple; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_gameFeatureChoiceGroupsExclusive = new InGameFeatureChoiceGroups();
    jcell_gameFeatureChoiceGroupsMultiple = new InGameFeatureChoiceGroups();
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_InGameFeatureChoiceGroups()
{
    this.hashtable = StdUtil.getInstance().createHashtable();
}
    

    this()
    {
        this.jfields_InGameFeatureChoiceGroups();
    }
    

    static InGameFeatureChoiceGroups getExclusiveInstance()
    {
        return InGameFeatureChoiceGroups.gameFeatureChoiceGroupsExclusive;
    }
    

    static InGameFeatureChoiceGroups getMultipleInstance()
    {
        return InGameFeatureChoiceGroups.gameFeatureChoiceGroupsMultiple;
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

