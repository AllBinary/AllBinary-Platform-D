// Generated Code Do Not Modify
module org_allbinary_layer_LayerManager;

import jall;
static import javax_microedition_lcdui_Graphics;
static import org_allbinary_TsUtil;
static import org_allbinary_logic_communication_log_LogUtil;
static import org_allbinary_string_CommonStrings;
static import org_allbinary_thread_SynchObject;
static import org_allbinary_util_BasicArrayList;
static import org_allbinary_util_BasicArrayListD;
static import org_allbinary_logic_ABSystemWrapper;
static import org_allbinary_layer_LayerManagerLoggingBase;
static import org_allbinary_layer_AllBinaryLayer;
static import org_allbinary_layer_Layer;

class LayerManager : JObjectBase
{
    alias Graphics = javax_microedition_lcdui_Graphics.Graphics;
    alias TsUtil = org_allbinary_TsUtil.TsUtil;
    alias LogUtil = org_allbinary_logic_communication_log_LogUtil.LogUtil;
    alias CommonStrings = org_allbinary_string_CommonStrings.CommonStrings;
    alias SynchObject = org_allbinary_thread_SynchObject.SynchObject;
    alias BasicArrayList = org_allbinary_util_BasicArrayList.BasicArrayList;
    alias BasicArrayListD = org_allbinary_util_BasicArrayListD.BasicArrayListD;
    alias ABSystemWrapper = org_allbinary_logic_ABSystemWrapper.ABSystemWrapper;
    alias LayerManagerLoggingBase = org_allbinary_layer_LayerManagerLoggingBase.LayerManagerLoggingBase;
    alias AllBinaryLayer = org_allbinary_layer_AllBinaryLayer.AllBinaryLayer;
    alias Layer = org_allbinary_layer_Layer.Layer;
    LogUtil logUtil;
    CommonStrings commonStrings;
    private ABSystemWrapper systemWrapper;
    private TsUtil tsUtil;
    private LayerManagerLoggingBase layerManagerLogging;
    private BasicArrayList list;
    private SynchObject anyType;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_LayerManager()
{
    this.logUtil = LogUtil.getInstance();
    this.commonStrings = CommonStrings.getInstance();
    this.systemWrapper = ABSystemWrapper.getInstance();
    this.tsUtil = TsUtil.getInstance();
    this.list = new BasicArrayListD();
    this.anyType = new SynchObject();
}
    

    this(LayerManagerLoggingBase layerManagerLogging)
    {
        this.jfields_LayerManager();
        this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.CONSTRUCTOR);
        this.layerManagerLogging = layerManagerLogging;
    }
    

    bool contains(AllBinaryLayer layerInterface)
    {
        return this.list.contains(layerInterface);
    }
    

    void update(AllBinaryLayer layerInterface)
    {
        bool had = this.list.remove(layerInterface);
        if (had) {
            AllBinaryLayer nextLayerInterface;
            int size = this.list.size();
            for (int index = 0; index < size; index++) {
                nextLayerInterface = jcast!(AllBinaryLayer)(this.list.get(index));
                if (layerInterface.getZP() > nextLayerInterface.getZP()) {
                    this.list.addAt(index, layerInterface);
                    return;
                }
            }
            this.list.add(layerInterface);
        }
    }
    

    void insert(AllBinaryLayer layerInterface)
    {
        AllBinaryLayer nextLayerInterface;
        int size = this.list.size();
        for (int index = 0; index < size; index++) {
            nextLayerInterface = jcast!(AllBinaryLayer)(this.list.get(index));
            if (layerInterface.getZP() > nextLayerInterface.getZP()) {
                this.appendAt(layerInterface, index);
                return;
            }
        }
        this.append(layerInterface);
    }
    

    void append(AllBinaryLayer layerInterface)
    {
        this.layerManagerLogging.append(layerInterface);
        this.list.add(layerInterface);
    }
    

    void appendAt(AllBinaryLayer layerInterface, int index)
    {
        this.layerManagerLogging.appendAt(layerInterface, index);
        this.list.addAt(index, layerInterface);
    }
    

    void remove(AllBinaryLayer layerInterface)
    {
        {
            this.layerManagerLogging.remove(layerInterface);
            bool result = this.list.remove(layerInterface);
            this.layerManagerLogging.removeResult(this, layerInterface, result);
        }
    }
    

    Layer getLayerAt(int index)
    {
        return jcast!(Layer)(this.list.objectArray[index]);
    }
    

    int getSize()
    {
        return this.list.size();
    }
    

    void cleanup()
    {
        {
            this.list.clear();
            this.layerManagerLogging.clear();
            this.tsUtil.gc();
            this.tsUtil.gc();
        }
    }
    

    void paint(Graphics g, int x, int y)
    {
        {
            Layer comp;
            for (int index = this.list.size(); --index >= 0; ) {
                comp = jcast!(Layer)(this.list.objectArray[index]);
                if (comp !is null && comp.isVisible()) {
                    comp.paint(g);
                }
            }
        }
    }
}

