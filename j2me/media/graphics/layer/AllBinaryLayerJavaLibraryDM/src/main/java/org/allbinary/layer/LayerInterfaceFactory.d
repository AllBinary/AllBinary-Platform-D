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
module org_allbinary_layer_LayerInterfaceFactory;

import jall;
static import org_allbinary_logic_communication_log_LogUtil;
static import org_allbinary_logic_string_StringMaker;
static import org_allbinary_logic_string_StringUtil;
static import org_allbinary_string_CommonStrings;
static import org_allbinary_util_ABHashtable;
static import org_allbinary_util_BasicArrayList;
static import org_allbinary_util_BasicArrayListD;
static import org_allbinary_util_BasicArrayListUtil;
static import org_allbinary_layer_Layer;
static import org_allbinary_layer_LayerInterfaceFactoryInterface;
static import org_allbinary_layer_AllBinaryLayer;

class LayerInterfaceFactory : JObjectBase
{
    alias LogUtil = org_allbinary_logic_communication_log_LogUtil.LogUtil;
    alias StringMaker = org_allbinary_logic_string_StringMaker.StringMaker;
    alias StringUtil = org_allbinary_logic_string_StringUtil.StringUtil;
    alias CommonStrings = org_allbinary_string_CommonStrings.CommonStrings;
    alias ABHashtable = org_allbinary_util_ABHashtable.ABHashtable;
    alias BasicArrayList = org_allbinary_util_BasicArrayList.BasicArrayList;
    alias BasicArrayListD = org_allbinary_util_BasicArrayListD.BasicArrayListD;
    alias BasicArrayListUtil = org_allbinary_util_BasicArrayListUtil.BasicArrayListUtil;
    alias Layer = org_allbinary_layer_Layer.Layer;
    alias LayerInterfaceFactoryInterface = org_allbinary_layer_LayerInterfaceFactoryInterface.LayerInterfaceFactoryInterface;
    alias AllBinaryLayer = org_allbinary_layer_AllBinaryLayer.AllBinaryLayer;
    LogUtil logUtil;
    private BasicArrayList list;
    private string HASHTABLE_LABEL = "Hashtable: ";
    private static __gshared LayerInterfaceFactory jcell_SINGLETON;
    private static ref LayerInterfaceFactory SINGLETON() { jclinit(); return jcell_SINGLETON; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_SINGLETON = new LayerInterfaceFactory();
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_LayerInterfaceFactory()
{
    this.logUtil = LogUtil.getInstance();
    this.list = BasicArrayListUtil.getInstance().getImmutableInstance();
}

this()
{
    this.jfields_LayerInterfaceFactory();
}
    

    static LayerInterfaceFactory getInstance()
    {
        return LayerInterfaceFactory.SINGLETON;
    }
    

    void init_()
    {
        this.list = new BasicArrayListD();
    }
    

    AllBinaryLayer getNexInstance(ABHashtable hashtable, int x, int y, int z)
    {
        CommonStrings commonStrings = CommonStrings.getInstance();
        this.logUtil.putF(jstr(new StringMaker().append(this.HASHTABLE_LABEL).append(StringUtil.getInstance().toString(hashtable))), this, commonStrings.GET_INSTANCE);
        Integer typeInteger = jcast!(Integer)(hashtable.get(Layer.ID));
        LayerInterfaceFactoryInterface layerInterfaceFactoryInterface = jcast!(LayerInterfaceFactoryInterface)(this.list.objectArray[typeInteger.intValue() - 1]);
        return layerInterfaceFactoryInterface.getNextInstance(hashtable, x, y, z);
    }
    

    void add(LayerInterfaceFactoryInterface layerInterfaceFactoryInterface)
    {
        this.list.add(layerInterfaceFactoryInterface);
    }
}

