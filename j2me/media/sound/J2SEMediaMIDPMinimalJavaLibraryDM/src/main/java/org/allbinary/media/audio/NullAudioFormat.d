/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2025 AllBinary 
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
module org_allbinary_media_audio_NullAudioFormat;

import jall;
static import javax_sound_sampled_AudioFormat;

class NullAudioFormat : JObjectBase
{
    alias AudioFormat = javax_sound_sampled_AudioFormat.AudioFormat;
    private static __gshared AudioFormat jcell_NULL_AUDIO_FORMAT;
    static ref AudioFormat NULL_AUDIO_FORMAT() { jclinit(); return jcell_NULL_AUDIO_FORMAT; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_NULL_AUDIO_FORMAT = new AudioFormat(AudioFormat.Encoding.PCM_UNSIGNED, 0.0f, 0, 0, 0, 0.0f, false);
}
}

