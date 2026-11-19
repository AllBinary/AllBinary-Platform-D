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
module org_allbinary_audio_AudioContentTypeDataFactory;

import jall;
static import org_allbinary_audio_AudioContentTypeData;

class AudioContentTypeDataFactory : JObjectBase
{
    alias AudioContentTypeData = org_allbinary_audio_AudioContentTypeData.AudioContentTypeData;
    AudioContentTypeData MIME_AUDIO_TONE;
    AudioContentTypeData MIME_AUDIO_AMR;
    AudioContentTypeData MIME_AUDIO_AMR_WB;
    AudioContentTypeData MIME_AUDIO_WAV;
    AudioContentTypeData MIME_AUDIO_MIDI;
    AudioContentTypeData MIME_AUDIO_SP_MIDI;
    private static __gshared AudioContentTypeDataFactory jcell_instance;
    private static ref AudioContentTypeDataFactory instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new AudioContentTypeDataFactory();
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_AudioContentTypeDataFactory()
{
    this.MIME_AUDIO_TONE = new AudioContentTypeData("audio/x-tone-seq");
    this.MIME_AUDIO_AMR = new AudioContentTypeData("audio/amr");
    this.MIME_AUDIO_AMR_WB = new AudioContentTypeData("audio/amr-wb");
    this.MIME_AUDIO_WAV = new AudioContentTypeData("audio/x-wav");
    this.MIME_AUDIO_MIDI = new AudioContentTypeData("audio/midi");
    this.MIME_AUDIO_SP_MIDI = new AudioContentTypeData("audio/sp-midi");
}
    

    static AudioContentTypeDataFactory getInstance()
    {
        return AudioContentTypeDataFactory.instance;
    }
    

    this()
    {
        this.jfields_AudioContentTypeDataFactory();
    }
}

