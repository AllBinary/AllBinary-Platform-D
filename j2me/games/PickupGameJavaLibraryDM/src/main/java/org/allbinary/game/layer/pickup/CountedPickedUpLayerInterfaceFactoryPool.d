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
module org_allbinary_game_layer_pickup_CountedPickedUpLayerInterfaceFactoryPool;

import jall;
static import org_allbinary_util_BasicArrayList;
static import org_allbinary_util_BasicArrayListD;

class CountedPickedUpLayerInterfaceFactoryPool : JObjectBase
{
    alias BasicArrayList = org_allbinary_util_BasicArrayList.BasicArrayList;
    alias BasicArrayListD = org_allbinary_util_BasicArrayListD.BasicArrayListD;
    private BasicArrayList list;
    private static __gshared CountedPickedUpLayerInterfaceFactoryPool jcell_SINGLETON;
    private static ref CountedPickedUpLayerInterfaceFactoryPool SINGLETON() { jclinit(); return jcell_SINGLETON; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_SINGLETON = new CountedPickedUpLayerInterfaceFactoryPool();
}
    

    this()
    {
        this.list = new BasicArrayListD();
    }
    

    BasicArrayList getList()
    {
        return this.list;
    }
    

    static CountedPickedUpLayerInterfaceFactoryPool getInstance()
    {
        return CountedPickedUpLayerInterfaceFactoryPool.SINGLETON;
    }
    

    static void init_()
    {
        CountedPickedUpLayerInterfaceFactoryPool.SINGLETON = new CountedPickedUpLayerInterfaceFactoryPool();
    }
}

