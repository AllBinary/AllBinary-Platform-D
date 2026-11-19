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
module org_allbinary_input_AllBinarySensorManager;

import jall;
static import org_allbinary_input_accelerometer_AccelerometerSensorFactory;
static import org_allbinary_input_gyro_GyroSensorFactory;
static import org_allbinary_logic_NullUtil;
static import org_allbinary_logic_communication_log_LogUtil;
static import org_allbinary_string_CommonStrings;
static import org_allbinary_util_BasicArrayList;
static import org_allbinary_util_BasicArrayListD;

class AllBinarySensorManager : JObjectBase
{
    alias AccelerometerSensorFactory = org_allbinary_input_accelerometer_AccelerometerSensorFactory.AccelerometerSensorFactory;
    alias GyroSensorFactory = org_allbinary_input_gyro_GyroSensorFactory.GyroSensorFactory;
    alias NullUtil = org_allbinary_logic_NullUtil.NullUtil;
    alias LogUtil = org_allbinary_logic_communication_log_LogUtil.LogUtil;
    alias CommonStrings = org_allbinary_string_CommonStrings.CommonStrings;
    alias BasicArrayList = org_allbinary_util_BasicArrayList.BasicArrayList;
    alias BasicArrayListD = org_allbinary_util_BasicArrayListD.BasicArrayListD;
    LogUtil logUtil;
    private CommonStrings commonStrings;
    string ORIENTATION_SENSOR_INPUT = "Orientation Sensor Input";
    string ORIENTATION_TYPE = "Orientation Type";
    private BasicArrayList list;
    private static __gshared JObject jcell_instance;
    private static ref JObject instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = NullUtil.getInstance().NULL_OBJECT;
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_AllBinarySensorManager()
{
    this.logUtil = LogUtil.getInstance();
    this.commonStrings = CommonStrings.getInstance();
    this.list = new BasicArrayListD();
}
    

    static AllBinarySensorManager getInstance()
    {
        if (AllBinarySensorManager.instance is NullUtil.getInstance().NULL_OBJECT) {
            AllBinarySensorManager.instance = new AllBinarySensorManager();
        }
        return jcast!(AllBinarySensorManager)(AllBinarySensorManager.instance);
    }
    

    this()
    {
        this.jfields_AllBinarySensorManager();
        try {
            GyroSensorFactory.init_();
            AccelerometerSensorFactory.init_();
        } catch (JException e) {
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.CONSTRUCTOR, e);
        }
    }
    

    void init_()
    {
    }
    

    BasicArrayList getSensorNamesList()
    {
        return this.list;
    }
    

    void shutdown()
    {
    }
}

