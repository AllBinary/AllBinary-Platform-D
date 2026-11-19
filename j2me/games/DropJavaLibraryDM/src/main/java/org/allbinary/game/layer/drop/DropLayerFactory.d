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
module org_allbinary_game_layer_drop_DropLayerFactory;

import jall;
static import org_allbinary_game_layer_pickup_PickedUpLayerInterfaceFactoryInterface;
static import org_allbinary_util_BasicArrayList;
static import org_allbinary_util_BasicArrayListD;
static import org_allbinary_util_BasicArrayListUtil;

class DropLayerFactory : JObjectBase
{
    alias PickedUpLayerInterfaceFactoryInterface = org_allbinary_game_layer_pickup_PickedUpLayerInterfaceFactoryInterface.PickedUpLayerInterfaceFactoryInterface;
    alias BasicArrayList = org_allbinary_util_BasicArrayList.BasicArrayList;
    alias BasicArrayListD = org_allbinary_util_BasicArrayListD.BasicArrayListD;
    alias BasicArrayListUtil = org_allbinary_util_BasicArrayListUtil.BasicArrayListUtil;
    private BasicArrayList list;
    private BasicArrayListUtil basicArrayListUtil;
    private static __gshared DropLayerFactory jcell_DROP_LAYER_FACTORY;
    private static ref DropLayerFactory DROP_LAYER_FACTORY() { jclinit(); return jcell_DROP_LAYER_FACTORY; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_DROP_LAYER_FACTORY = new DropLayerFactory();
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_DropLayerFactory()
{
    this.list = new BasicArrayListD();
    this.basicArrayListUtil = BasicArrayListUtil.getInstance();
}
    

    this()
    {
        this.jfields_DropLayerFactory();
    }
    

    void clear()
    {
        this.list.clear();
    }
    

    static DropLayerFactory getInstance()
    {
        return DropLayerFactory.DROP_LAYER_FACTORY;
    }
    

    int getSize()
    {
        return this.list.size();
    }
    

    PickedUpLayerInterfaceFactoryInterface getRandomInstance()
    {
        return jcast!(PickedUpLayerInterfaceFactoryInterface)(this.basicArrayListUtil.getRandom(this.list));
    }
    

    void add(PickedUpLayerInterfaceFactoryInterface layerInterfaceFactoryInterface)
    {
        this.list.add(layerInterfaceFactoryInterface);
    }
    

    BasicArrayList getList()
    {
        return this.list;
    }
}

