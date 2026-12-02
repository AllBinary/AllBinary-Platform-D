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
module org_allbinary_media_graphics_geography_map_racetrack_drop_RaceTrackAdjacentDropLayerFactory;

import jall;
static import org_allbinary_util_BasicArrayList;
static import org_allbinary_util_BasicArrayListD;
static import org_allbinary_util_BasicArrayListUtil;
static import org_allbinary_layer_LayerInterfaceFactoryInterface;

class RaceTrackAdjacentDropLayerFactory : JObjectBase
{
    alias BasicArrayList = org_allbinary_util_BasicArrayList.BasicArrayList;
    alias BasicArrayListD = org_allbinary_util_BasicArrayListD.BasicArrayListD;
    alias BasicArrayListUtil = org_allbinary_util_BasicArrayListUtil.BasicArrayListUtil;
    alias LayerInterfaceFactoryInterface = org_allbinary_layer_LayerInterfaceFactoryInterface.LayerInterfaceFactoryInterface;
    private BasicArrayList list;
    private BasicArrayListUtil basicArrayListUtil;
    private static __gshared RaceTrackAdjacentDropLayerFactory jcell_DROP_LAYER_FACTORY;
    private static ref RaceTrackAdjacentDropLayerFactory DROP_LAYER_FACTORY() { jclinit(); return jcell_DROP_LAYER_FACTORY; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_DROP_LAYER_FACTORY = new RaceTrackAdjacentDropLayerFactory();
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_RaceTrackAdjacentDropLayerFactory()
{
    this.list = new BasicArrayListD();
    this.basicArrayListUtil = BasicArrayListUtil.getInstance();
}
    

    this()
    {
        this.jfields_RaceTrackAdjacentDropLayerFactory();
    }
    

    void clear()
    {
        this.list.clear();
    }
    

    static RaceTrackAdjacentDropLayerFactory getInstance()
    {
        return RaceTrackAdjacentDropLayerFactory.DROP_LAYER_FACTORY;
    }
    

    int getSize()
    {
        return this.list.size();
    }
    

    LayerInterfaceFactoryInterface getRandomInstance()
    {
        return jcast!(LayerInterfaceFactoryInterface)(this.basicArrayListUtil.getRandom(this.list));
    }
    

    void add(LayerInterfaceFactoryInterface layerInterfaceFactoryInterface)
    {
        this.list.add(layerInterfaceFactoryInterface);
    }
}

