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
module org_allbinary_game_layer_LevelLayersFinder;

import jall;
static import java_util_Enumeration;
static import org_allbinary_layer_Layer;
static import org_allbinary_logic_math_SmallIntegerSingletonFactory;
static import org_allbinary_util_ABHashtable;
static import org_allbinary_util_BasicArrayList;
static import org_allbinary_util_BasicArrayListD;
static import org_allbinary_util_EnumerationUtil;

class LevelLayersFinder : JObjectBase
{
    alias Enumeration = java_util_Enumeration.Enumeration;
    alias Layer = org_allbinary_layer_Layer.Layer;
    alias SmallIntegerSingletonFactory = org_allbinary_logic_math_SmallIntegerSingletonFactory.SmallIntegerSingletonFactory;
    alias ABHashtable = org_allbinary_util_ABHashtable.ABHashtable;
    alias BasicArrayList = org_allbinary_util_BasicArrayList.BasicArrayList;
    alias BasicArrayListD = org_allbinary_util_BasicArrayListD.BasicArrayListD;
    alias EnumerationUtil = org_allbinary_util_EnumerationUtil.EnumerationUtil;
    private EnumerationUtil enumerationUtil;
    private static __gshared LevelLayersFinder jcell_instance;
    private static ref LevelLayersFinder instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new LevelLayersFinder();
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_LevelLayersFinder()
{
    this.enumerationUtil = EnumerationUtil.getInstance();
}

this()
{
    this.jfields_LevelLayersFinder();
}
    

    static LevelLayersFinder getInstance()
    {
        return LevelLayersFinder.instance;
    }
    

    BasicArrayList get(ABHashtable hashtable)
    {
        SmallIntegerSingletonFactory smallIntegerSingletonFactory = SmallIntegerSingletonFactory.getInstance();
        BasicArrayList list = new BasicArrayListD();
        Enumeration enumeration = hashtable.keys();
        ABHashtable layerHashtableCanBeNull;
        Integer integerCanBeNull;
        Integer cachedIntegerCanBeNull;
        while (this.enumerationUtil.hasMoreElements(enumeration)) {
            layerHashtableCanBeNull = jcast!(ABHashtable)(hashtable.get(this.enumerationUtil.nextElement(enumeration)));
            integerCanBeNull = jcast!(Integer)(layerHashtableCanBeNull.get(Layer.ID));
            cachedIntegerCanBeNull = smallIntegerSingletonFactory.getAt(integerCanBeNull.intValue());
            if (!list.contains(cachedIntegerCanBeNull)) {
                list.add(cachedIntegerCanBeNull);
            }
        }
        return list;
    }
}

