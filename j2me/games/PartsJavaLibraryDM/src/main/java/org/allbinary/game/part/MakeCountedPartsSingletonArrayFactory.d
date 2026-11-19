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
module org_allbinary_game_part_MakeCountedPartsSingletonArrayFactory;

import jall;
static import org_allbinary_game_layer_pickup_CountedPickedUpLayerInterfaceFactory;
static import org_allbinary_game_layer_pickup_CountedPickedUpLayerInterfaceFactoryPool;
static import org_allbinary_logic_communication_log_LogUtil;
static import org_allbinary_logic_string_StringMaker;
static import org_allbinary_string_CommonStrings;
static import org_allbinary_util_BasicArrayList;
static import org_allbinary_util_BasicArrayListD;
static import org_allbinary_util_BasicArrayListUtil;
static import org_allbinary_game_part_CountedLayerInterfaceFactoryPart;
static import org_allbinary_game_part_PartInterface;

class MakeCountedPartsSingletonArrayFactory : JObjectBase
{
    alias CountedPickedUpLayerInterfaceFactory = org_allbinary_game_layer_pickup_CountedPickedUpLayerInterfaceFactory.CountedPickedUpLayerInterfaceFactory;
    alias CountedPickedUpLayerInterfaceFactoryPool = org_allbinary_game_layer_pickup_CountedPickedUpLayerInterfaceFactoryPool.CountedPickedUpLayerInterfaceFactoryPool;
    alias LogUtil = org_allbinary_logic_communication_log_LogUtil.LogUtil;
    alias StringMaker = org_allbinary_logic_string_StringMaker.StringMaker;
    alias CommonStrings = org_allbinary_string_CommonStrings.CommonStrings;
    alias BasicArrayList = org_allbinary_util_BasicArrayList.BasicArrayList;
    alias BasicArrayListD = org_allbinary_util_BasicArrayListD.BasicArrayListD;
    alias BasicArrayListUtil = org_allbinary_util_BasicArrayListUtil.BasicArrayListUtil;
    alias CountedLayerInterfaceFactoryPart = org_allbinary_game_part_CountedLayerInterfaceFactoryPart.CountedLayerInterfaceFactoryPart;
    alias PartInterface = org_allbinary_game_part_PartInterface.PartInterface;
    LogUtil logUtil;
    private BasicArrayList list;
    private static __gshared MakeCountedPartsSingletonArrayFactory jcell_instance;
    private static ref MakeCountedPartsSingletonArrayFactory instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new MakeCountedPartsSingletonArrayFactory();
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_MakeCountedPartsSingletonArrayFactory()
{
    this.logUtil = LogUtil.getInstance();
    this.list = BasicArrayListUtil.getInstance().getImmutableInstance();
}

this()
{
    this.jfields_MakeCountedPartsSingletonArrayFactory();
}
    

    static MakeCountedPartsSingletonArrayFactory getInstance()
    {
        return MakeCountedPartsSingletonArrayFactory.instance;
    }
    

    PartInterface[] getUpdated(PartInterface[] partInterfaceArray)
    {
        this.list = new BasicArrayListD();
        for (int index = 0; index < cast(int) partInterfaceArray.length; index++) {
            this.list.add(partInterfaceArray[index]);
        }
        BasicArrayList countedBasicArrayList = CountedPickedUpLayerInterfaceFactoryPool.getInstance().getList();
        CountedPickedUpLayerInterfaceFactory layerInterfaceFactoryInterface;
        int size = countedBasicArrayList.size();
        for (int index = 0; index < size; index++) {
            layerInterfaceFactoryInterface = jcast!(CountedPickedUpLayerInterfaceFactory)(countedBasicArrayList.objectArray[index]);
            this.list.add(new CountedLayerInterfaceFactoryPart(0, layerInterfaceFactoryInterface));
        }
        StringMaker stringBuffer = new StringMaker();
        stringBuffer.append("Total Parts: ");
        stringBuffer.appendint(this.list.size());
        stringBuffer.append(" Counted: ");
        stringBuffer.appendint(countedBasicArrayList.size());
        CommonStrings commonStrings = CommonStrings.getInstance();
        this.logUtil.putF(jstr(stringBuffer), this, commonStrings.GET_INSTANCE);
        PartInterface[] newPartInterfaceArray = new PartInterface[](this.list.size());
        int newSize = cast(int) newPartInterfaceArray.length;
        for (int index = 0; index < newSize; index++) {
            newPartInterfaceArray[index] = jcast!(PartInterface)(this.list.get(index));
        }
        return newPartInterfaceArray;
    }
}

