/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2022 AllBinary 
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
module org_allbinary_media_audio_NoSound;

import jall;
static import org_allbinary_logic_string_StringUtil;
static import org_allbinary_media_audio_Sound;
static import org_allbinary_media_audio_NoPlayer;

class NoSound : org_allbinary_media_audio_Sound.Sound
{
    alias StringUtil = org_allbinary_logic_string_StringUtil.StringUtil;
    alias Sound = org_allbinary_media_audio_Sound.Sound;
    alias NoPlayer = org_allbinary_media_audio_NoPlayer.NoPlayer;
    private static __gshared NoSound jcell_instance;
    private static ref NoSound instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new NoSound();
}
    

    static NoSound getInstance()
    {
        return NoSound.instance;
    }
    

    this()
    {
        super(StringUtil.getInstance().EMPTY_STRING);
        this.setPlayerP(NoPlayer.NO_PLAYER);
    }
}

