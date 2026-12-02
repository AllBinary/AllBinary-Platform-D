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
module org_allbinary_media_AllBinaryVibration;

import jall;
static import org_allbinary_game_configuration_GameConfigurationCentral;
static import org_allbinary_media_AllBinaryVibrationME;
static import org_allbinary_media_AllBinaryNoVibration;

class AllBinaryVibration : org_allbinary_media_AllBinaryVibrationME.AllBinaryVibrationME
{
    alias GameConfigurationCentral = org_allbinary_game_configuration_GameConfigurationCentral.GameConfigurationCentral;
    alias AllBinaryVibrationME = org_allbinary_media_AllBinaryVibrationME.AllBinaryVibrationME;
    alias AllBinaryNoVibration = org_allbinary_media_AllBinaryNoVibration.AllBinaryNoVibration;
    private static __gshared AllBinaryVibrationME jcell_VIBRATION;
    private static ref AllBinaryVibrationME VIBRATION() { jclinit(); return jcell_VIBRATION; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_VIBRATION = AllBinaryNoVibration.NO_VIBRATION;
}
    static if (__traits(hasMember, org_allbinary_media_AllBinaryVibrationME.AllBinaryVibrationME, "vibrate") && __traits(getOverloads, org_allbinary_media_AllBinaryVibrationME.AllBinaryVibrationME, "vibrate").length > 0) alias vibrate = org_allbinary_media_AllBinaryVibrationME.AllBinaryVibrationME.vibrate;
    

    this()
    {
    }
    

    static AllBinaryVibrationME getInstance()
    {
        return AllBinaryVibration.VIBRATION;
    }
    

    static void init_()
    {
        if (GameConfigurationCentral.getInstance().VIBRATION.getValue().intValue() == 0) {
            AllBinaryVibration.VIBRATION = AllBinaryNoVibration.NO_VIBRATION;
        } else {
            AllBinaryVibration.VIBRATION = new AllBinaryVibration();
        }
    }
    

    override void vibrate(int duration, int type, int volume)
    {
    }
}

