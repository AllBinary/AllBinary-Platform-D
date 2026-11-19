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
module org_allbinary_input_AllBinarySensor;

import jall;
static import org_allbinary_logic_communication_log_ForcedLogUtil;
static import org_allbinary_logic_communication_log_LogUtil;
static import org_allbinary_string_CommonStrings;
static import org_allbinary_input_AllBinarySensorListener;

class AllBinarySensor : JObjectBase, org_allbinary_input_AllBinarySensorListener.AllBinarySensorListener
{
    alias ForcedLogUtil = org_allbinary_logic_communication_log_ForcedLogUtil.ForcedLogUtil;
    alias LogUtil = org_allbinary_logic_communication_log_LogUtil.LogUtil;
    alias CommonStrings = org_allbinary_string_CommonStrings.CommonStrings;
    alias AllBinarySensorListener = org_allbinary_input_AllBinarySensorListener.AllBinarySensorListener;
    LogUtil logUtil;
    CommonStrings commonStrings;
    private static __gshared AllBinarySensor jcell_NULL_ALLBINARY_SENSOR;
    static ref AllBinarySensor NULL_ALLBINARY_SENSOR() { jclinit(); return jcell_NULL_ALLBINARY_SENSOR; }
    private static __gshared int jcell_max;
    private static ref int max() { jclinit(); return jcell_max; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_NULL_ALLBINARY_SENSOR = new AllBinarySensor();
    jcell_max = 100;
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_AllBinarySensor()
{
    this.logUtil = LogUtil.getInstance();
    this.commonStrings = CommonStrings.getInstance();
}
    

    this()
    {
        this.jfields_AllBinarySensor();
    }
    

    void init_()
    {
    }
    

    void update()
    {
    }
    

    static void setMax(int max)
    {
        AllBinarySensor.max = max;
    }
    

    static int getMax()
    {
        return AllBinarySensor.max;
    }
    

    int getId()
    {
        return AllBinarySensor.getMax();
    }
    

    void shutdown()
    {
        this.logUtil.putF(this.commonStrings.START, this, "shutdown");
    }
    

    void onSensorChange()
    {
        ForcedLogUtil.log(this.commonStrings.NOT_IMPLEMENTED, this);
    }
}

