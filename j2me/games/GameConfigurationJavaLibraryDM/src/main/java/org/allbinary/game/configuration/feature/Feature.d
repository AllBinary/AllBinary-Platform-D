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
module org_allbinary_game_configuration_feature_Feature;

import jall;
static import org_allbinary_game_configuration_event_ChangedGameFeatureListener;
static import org_allbinary_logic_StdUtil;
static import org_allbinary_util_ABHashtable;

class Feature : JObjectBase
{
    alias ChangedGameFeatureListener = org_allbinary_game_configuration_event_ChangedGameFeatureListener.ChangedGameFeatureListener;
    alias StdUtil = org_allbinary_logic_StdUtil.StdUtil;
    alias ABHashtable = org_allbinary_util_ABHashtable.ABHashtable;
    private string name;
    private static __gshared ABHashtable jcell_hashtable;
    private static ref ABHashtable hashtable() { jclinit(); return jcell_hashtable; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_hashtable = StdUtil.getInstance().createHashtable();
}
    

    this(string name)
    {
        this.name = name;
        Feature.add(name, this);
        ChangedGameFeatureListener.getInstance().add(this);
    }
    

    static Feature getInstance(string name)
    {
        return jcast!(Feature)(Feature.hashtable.get(name));
    }
    

    private static void add(string name, Feature gameFeature)
    {
        Feature.hashtable.put(name, gameFeature);
    }
    

    override string toString()
    {
        return this.getName();
    }
    

    string getName()
    {
        return this.name;
    }
}

