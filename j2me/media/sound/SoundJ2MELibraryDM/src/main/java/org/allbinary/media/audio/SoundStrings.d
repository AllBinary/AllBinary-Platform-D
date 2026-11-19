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
module org_allbinary_media_audio_SoundStrings;

import jall;

class SoundStrings : JObjectBase
{
    string STOP_ALL = "stopAll";
    string CLOSE_ALL = "closeAll";
    string SOUND = " Sound: ";
    string INIT_SOUND = "Initializing Sound: ";
    string STOPPING_SOUND = "Stopping Sound: ";
    string CLOSING_SOUND = "Closing Sound: ";
    private static __gshared SoundStrings jcell_instance;
    private static ref SoundStrings instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new SoundStrings();
}
    

    static SoundStrings getInstance()
    {
        return SoundStrings.instance;
    }
}

