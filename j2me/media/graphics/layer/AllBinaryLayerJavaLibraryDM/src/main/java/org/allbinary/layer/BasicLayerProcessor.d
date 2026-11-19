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
module org_allbinary_layer_BasicLayerProcessor;

import jall;
static import org_allbinary_logic_communication_log_LogUtil;
static import org_allbinary_string_CommonStrings;
static import org_allbinary_util_BasicArrayList;
static import org_allbinary_util_BasicArrayListD;
static import org_allbinary_layer_AllBinaryLayer;
static import org_allbinary_layer_AllBinaryLayerManager;

class BasicLayerProcessor : JObjectBase
{
    alias LogUtil = org_allbinary_logic_communication_log_LogUtil.LogUtil;
    alias CommonStrings = org_allbinary_string_CommonStrings.CommonStrings;
    alias BasicArrayList = org_allbinary_util_BasicArrayList.BasicArrayList;
    alias BasicArrayListD = org_allbinary_util_BasicArrayListD.BasicArrayListD;
    alias AllBinaryLayer = org_allbinary_layer_AllBinaryLayer.AllBinaryLayer;
    alias AllBinaryLayerManager = org_allbinary_layer_AllBinaryLayerManager.AllBinaryLayerManager;
    LogUtil logUtil;
    private BasicArrayList list;
    private static __gshared BasicLayerProcessor jcell_NULL_LAYER_PROCESSOR;
    static ref BasicLayerProcessor NULL_LAYER_PROCESSOR() { jclinit(); return jcell_NULL_LAYER_PROCESSOR; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_NULL_LAYER_PROCESSOR = new BasicLayerProcessor();
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_BasicLayerProcessor()
{
    this.logUtil = LogUtil.getInstance();
    this.list = new BasicArrayListD();
}
    

    this()
    {
        this.jfields_BasicLayerProcessor();
    }
    

    void add(AllBinaryLayer layerInterface)
    {
        if (!this.list.contains(layerInterface)) {
            this.list.add(layerInterface);
        }
    }
    

    void process(AllBinaryLayerManager allBinaryLayerManager)
    {
        throw jthrowable(new JException(CommonStrings.getInstance().NOT_IMPLEMENTED));
    }
    

    BasicArrayList getList()
    {
        return this.list;
    }
}

