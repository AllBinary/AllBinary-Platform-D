// Generated Code Do Not Modify
module org_allbinary_game_layer_drop_PlacedLayerFactory;

import jall;
static import org_allbinary_layer_AllBinaryLayerFactoryInterface;
static import org_allbinary_util_BasicArrayList;
static import org_allbinary_util_BasicArrayListD;
static import org_allbinary_util_BasicArrayListUtil;

class PlacedLayerFactory : JObjectBase
{
    alias AllBinaryLayerFactoryInterface = org_allbinary_layer_AllBinaryLayerFactoryInterface.AllBinaryLayerFactoryInterface;
    alias BasicArrayList = org_allbinary_util_BasicArrayList.BasicArrayList;
    alias BasicArrayListD = org_allbinary_util_BasicArrayListD.BasicArrayListD;
    alias BasicArrayListUtil = org_allbinary_util_BasicArrayListUtil.BasicArrayListUtil;
    private BasicArrayList list;
    private BasicArrayListUtil basicArrayListUtil;
    private static __gshared PlacedLayerFactory jcell_instance;
    private static ref PlacedLayerFactory instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new PlacedLayerFactory();
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_PlacedLayerFactory()
{
    this.list = new BasicArrayListD();
    this.basicArrayListUtil = BasicArrayListUtil.getInstance();
}
    

    this()
    {
        this.jfields_PlacedLayerFactory();
    }
    

    void clear()
    {
        this.list.clear();
    }
    

    static PlacedLayerFactory getInstance()
    {
        return PlacedLayerFactory.instance;
    }
    

    int getSize()
    {
        return this.list.size();
    }
    

    AllBinaryLayerFactoryInterface getRandomInstance()
    {
        return jcast!(AllBinaryLayerFactoryInterface)(this.basicArrayListUtil.getRandom(this.list));
    }
    

    void add(AllBinaryLayerFactoryInterface layerInterfaceFactoryInterface)
    {
        this.list.add(layerInterfaceFactoryInterface);
    }
}

