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
module org_allbinary_media_audio_EarlySoundsFactory;

import jall;
static import org_allbinary_media_audio_BaseSoundsFactory;
static import org_allbinary_media_audio_Sound;
static import org_allbinary_media_audio_SelectSound;
static import org_allbinary_media_audio_ErrorSound;

class EarlySoundsFactory : org_allbinary_media_audio_BaseSoundsFactory.BaseSoundsFactory
{
    alias BaseSoundsFactory = org_allbinary_media_audio_BaseSoundsFactory.BaseSoundsFactory;
    alias Sound = org_allbinary_media_audio_Sound.Sound;
    alias SelectSound = org_allbinary_media_audio_SelectSound.SelectSound;
    alias ErrorSound = org_allbinary_media_audio_ErrorSound.ErrorSound;
    private static __gshared EarlySoundsFactory jcell_instance;
    private static ref EarlySoundsFactory instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new EarlySoundsFactory();
}
    static if (__traits(hasMember, org_allbinary_media_audio_BaseSoundsFactory.BaseSoundsFactory, "getSoundInterfaceArray") && __traits(getOverloads, org_allbinary_media_audio_BaseSoundsFactory.BaseSoundsFactory, "getSoundInterfaceArray").length > 0) alias getSoundInterfaceArray = org_allbinary_media_audio_BaseSoundsFactory.BaseSoundsFactory.getSoundInterfaceArray;
    

    override Sound[] getSoundInterfaceArray()
    {
        Sound[] soundInterfaceArray = new Sound[](2);
        int index = 0;
        soundInterfaceArray[index++] = SelectSound.getInstance();
        soundInterfaceArray[index++] = ErrorSound.getInstance();
        return soundInterfaceArray;
    }
    

    static EarlySoundsFactory getInstance()
    {
        return EarlySoundsFactory.instance;
    }
}

