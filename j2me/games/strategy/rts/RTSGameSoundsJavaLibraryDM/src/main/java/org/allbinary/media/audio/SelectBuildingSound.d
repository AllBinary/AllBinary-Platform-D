/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2002 AllBinary 
 *  
 * By agreeing to this license you and any business entity you represent are 
 * legally bound to the AllBinary Open License Version 1 legal agreement. 
 *  
 * You may obtain the AllBinary Open License Version 1 legal agreement from 
 * AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
 *  
 * Created By: Travis Berthelot  
 */
// Generated Code Do Not Modify
module org_allbinary_media_audio_SelectBuildingSound;

import jall;
static import org_allbinary_media_audio_CompositeSound;
static import org_allbinary_media_audio_Sound;

class SelectBuildingSound : org_allbinary_media_audio_CompositeSound.CompositeSound
{
    alias CompositeSound = org_allbinary_media_audio_CompositeSound.CompositeSound;
    alias Sound = org_allbinary_media_audio_Sound.Sound;
    private static __gshared Sound jcell_soundInterface;
    private static ref Sound soundInterface() { jclinit(); return jcell_soundInterface; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_soundInterface = new SelectBuildingSound();
}
    

    this()
    {
        super("resource:/wav/select_building.wav");
    }
    

    static Sound getInstance()
    {
        return SelectBuildingSound.soundInterface;
    }
}

