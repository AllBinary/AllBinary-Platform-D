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
module org_allbinary_layer_LayerManagerLogging;

import jall;
static import org_allbinary_TsUtil;
static import org_allbinary_logic_communication_log_LogUtil;
static import org_allbinary_logic_string_StringMaker;
static import org_allbinary_logic_string_StringUtil;
static import org_allbinary_string_CommonSeps;
static import org_allbinary_layer_LayerManagerLoggingBase;
static import org_allbinary_layer_AllBinaryLayer;
static import org_allbinary_layer_LayerManager;

class LayerManagerLogging : org_allbinary_layer_LayerManagerLoggingBase.LayerManagerLoggingBase
{
    alias TsUtil = org_allbinary_TsUtil.TsUtil;
    alias LogUtil = org_allbinary_logic_communication_log_LogUtil.LogUtil;
    alias StringMaker = org_allbinary_logic_string_StringMaker.StringMaker;
    alias StringUtil = org_allbinary_logic_string_StringUtil.StringUtil;
    alias CommonSeps = org_allbinary_string_CommonSeps.CommonSeps;
    alias LayerManagerLoggingBase = org_allbinary_layer_LayerManagerLoggingBase.LayerManagerLoggingBase;
    alias AllBinaryLayer = org_allbinary_layer_AllBinaryLayer.AllBinaryLayer;
    alias LayerManager = org_allbinary_layer_LayerManager.LayerManager;
    LogUtil logUtil;
    private StringMaker stringBuilder;
    private string APPEND = "append";
    private string APPEND_ = " append: ";
    private string _AT_ = " at: ";
    private string ATTEMPT_REMOVE_ = " Remove Attempt: ";
    private string REMOVE_ = " Remove: ";
    private string REMOVE = "remove";
    private string DID_NOT_REMOVE = " Did not remove: ";
    private string CLEAR = " Clear List";
    private static __gshared LayerManagerLogging jcell_instance;
    private static ref LayerManagerLogging instance() { jclinit(); return jcell_instance; }
    private static __gshared bool jcell_removeFailed;
    private static ref bool removeFailed() { jclinit(); return jcell_removeFailed; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new LayerManagerLogging();
    jcell_removeFailed = false;
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_LayerManagerLogging()
{
    this.logUtil = LogUtil.getInstance();
    this.stringBuilder = new StringMaker();
}

this()
{
    this.jfields_LayerManagerLogging();
}
    static if (__traits(hasMember, org_allbinary_layer_LayerManagerLoggingBase.LayerManagerLoggingBase, "append") && __traits(getOverloads, org_allbinary_layer_LayerManagerLoggingBase.LayerManagerLoggingBase, "append").length > 0) alias append = org_allbinary_layer_LayerManagerLoggingBase.LayerManagerLoggingBase.append;
    static if (__traits(hasMember, org_allbinary_layer_LayerManagerLoggingBase.LayerManagerLoggingBase, "appendAt") && __traits(getOverloads, org_allbinary_layer_LayerManagerLoggingBase.LayerManagerLoggingBase, "appendAt").length > 0) alias appendAt = org_allbinary_layer_LayerManagerLoggingBase.LayerManagerLoggingBase.appendAt;
    static if (__traits(hasMember, org_allbinary_layer_LayerManagerLoggingBase.LayerManagerLoggingBase, "remove") && __traits(getOverloads, org_allbinary_layer_LayerManagerLoggingBase.LayerManagerLoggingBase, "remove").length > 0) alias remove = org_allbinary_layer_LayerManagerLoggingBase.LayerManagerLoggingBase.remove;
    static if (__traits(hasMember, org_allbinary_layer_LayerManagerLoggingBase.LayerManagerLoggingBase, "removeResult") && __traits(getOverloads, org_allbinary_layer_LayerManagerLoggingBase.LayerManagerLoggingBase, "removeResult").length > 0) alias removeResult = org_allbinary_layer_LayerManagerLoggingBase.LayerManagerLoggingBase.removeResult;
    static if (__traits(hasMember, org_allbinary_layer_LayerManagerLoggingBase.LayerManagerLoggingBase, "clear") && __traits(getOverloads, org_allbinary_layer_LayerManagerLoggingBase.LayerManagerLoggingBase, "clear").length > 0) alias clear = org_allbinary_layer_LayerManagerLoggingBase.LayerManagerLoggingBase.clear;
    

    static LayerManagerLogging getInstance()
    {
        return LayerManagerLogging.instance;
    }
    

    override void append(AllBinaryLayer layerInterface)
    {
        this.stringBuilder.delete_(0, this.stringBuilder.length());
        this.logUtil.putF(jstr(this.stringBuilder.appendint(TsUtil.getInstance().hashCode(this)).append(this.APPEND_).append(layerInterface.getName())), this, this.APPEND);
    }
    

    override void appendAt(AllBinaryLayer layerInterface, int index)
    {
        this.stringBuilder.delete_(0, this.stringBuilder.length());
        this.logUtil.putF(jstr(this.stringBuilder.appendint(TsUtil.getInstance().hashCode(this)).append(this.APPEND_).append(layerInterface.getName()).append(this._AT_).appendint(index)), this, this.APPEND);
    }
    

    override void remove(AllBinaryLayer layerInterface)
    {
        if (layerInterface is null) {
            this.stringBuilder.delete_(0, this.stringBuilder.length());
            this.logUtil.putF(jstr(this.stringBuilder.appendint(TsUtil.getInstance().hashCode(this)).append(this.ATTEMPT_REMOVE_).append(StringUtil.getInstance().toString(layerInterface))), this, this.REMOVE);
        } else {
            this.stringBuilder.delete_(0, this.stringBuilder.length());
            this.logUtil.putF(jstr(this.stringBuilder.appendint(TsUtil.getInstance().hashCode(this)).append(this.ATTEMPT_REMOVE_).append(layerInterface.getName())), this, this.REMOVE);
        }
    }
    

    override void removeResult(LayerManager layerManager, AllBinaryLayer layerInterface, bool result)
    {
        if (layerInterface is null) {
            this.stringBuilder.delete_(0, this.stringBuilder.length());
            this.logUtil.putF(jstr(this.stringBuilder.appendint(TsUtil.getInstance().hashCode(this)).append(this.REMOVE_).append(StringUtil.getInstance().toString(layerInterface))), this, this.REMOVE);
        } else if (result) {
            if (LayerManagerLogging.removeFailed) {
                this.stringBuilder.delete_(0, this.stringBuilder.length());
                this.logUtil.putF(jstr(this.stringBuilder.appendint(TsUtil.getInstance().hashCode(this)).append(this.REMOVE_).append(layerInterface.getName())), this, this.REMOVE);
            }
        } else {
            this.stringBuilder.delete_(0, this.stringBuilder.length());
            this.logUtil.putF(jstr(this.stringBuilder.appendint(TsUtil.getInstance().hashCode(this)).append(this.DID_NOT_REMOVE).append(layerInterface.getName())), this, this.REMOVE);
            LayerManagerLogging.removeFailed = true;
        }
    }
    

    private void log(LayerManager layerManager)
    {
        this.stringBuilder.delete_(0, this.stringBuilder.length());
        int size = layerManager.getSize();
        CommonSeps commonSeps = CommonSeps.getInstance();
        this.stringBuilder.append(Integer.toHexString(TsUtil.getInstance().hashCode(layerManager))).append(commonSeps.COLON_SEP);
        this.stringBuilder.appendint(size).append(commonSeps.COLON_SEP);
        AllBinaryLayer allBinaryLayer;
        for (int index = 0; index < size; index++) {
            allBinaryLayer = (jcast!(AllBinaryLayer)(layerManager.getLayerAt(index)));
            this.stringBuilder.append(allBinaryLayer.getName()).append(commonSeps.COMMA);
        }
        this.logUtil.putF(jstr(this.stringBuilder), this, this.REMOVE);
    }
    

    override void clear()
    {
        this.stringBuilder.delete_(0, this.stringBuilder.length());
        this.logUtil.putF(jstr(this.stringBuilder.appendint(TsUtil.getInstance().hashCode(this)).append(this.CLEAR)), this, this.CLEAR);
    }
}

