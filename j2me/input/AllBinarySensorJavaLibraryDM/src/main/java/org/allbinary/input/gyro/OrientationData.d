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
module org_allbinary_input_gyro_OrientationData;

import jall;

class OrientationData : JObjectBase
{
    string ORIENTATION_SENSOR_INPUT = "Orientation Sensor Input";
    string ORIENTATION_TYPE = "Orientation Type";
    private static __gshared OrientationData jcell_SINGLETON;
    private static ref OrientationData SINGLETON() { jclinit(); return jcell_SINGLETON; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_SINGLETON = new OrientationData();
}
    

    this()
    {
    }
    

    static OrientationData getInstance()
    {
        return OrientationData.SINGLETON;
    }
}

