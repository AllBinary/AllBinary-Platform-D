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
module org_allbinary_input_NoAllBinarySensor;

import jall;
static import org_allbinary_input_AllBinarySensor;

class NoAllBinarySensor : org_allbinary_input_AllBinarySensor.AllBinarySensor
{
    alias AllBinarySensor = org_allbinary_input_AllBinarySensor.AllBinarySensor;
    private static __gshared NoAllBinarySensor jcell_instance;
    private static ref NoAllBinarySensor instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new NoAllBinarySensor();
}
    

    static NoAllBinarySensor getInstance()
    {
        return NoAllBinarySensor.instance;
    }
    

    this()
    {
    }
}

