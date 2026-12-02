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
module org_allbinary_media_AllBinaryNoVibration;

import jall;
static import org_allbinary_media_AllBinaryVibrationME;

class AllBinaryNoVibration : org_allbinary_media_AllBinaryVibrationME.AllBinaryVibrationME
{
    alias AllBinaryVibrationME = org_allbinary_media_AllBinaryVibrationME.AllBinaryVibrationME;
    private static __gshared AllBinaryVibrationME jcell_NO_VIBRATION;
    static ref AllBinaryVibrationME NO_VIBRATION() { jclinit(); return jcell_NO_VIBRATION; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_NO_VIBRATION = new AllBinaryNoVibration();
}
    static if (__traits(hasMember, org_allbinary_media_AllBinaryVibrationME.AllBinaryVibrationME, "vibrate") && __traits(getOverloads, org_allbinary_media_AllBinaryVibrationME.AllBinaryVibrationME, "vibrate").length > 0) alias vibrate = org_allbinary_media_AllBinaryVibrationME.AllBinaryVibrationME.vibrate;
    

    override void vibrate(int duration, int type, int volume)
    {
    }
}

