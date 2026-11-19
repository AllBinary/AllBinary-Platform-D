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
module org_allbinary_media_audio_SoundsFactoryInterface;

import jall;
static import org_allbinary_media_audio_Sound;

interface SoundsFactoryInterface : JObject
{
    alias Sound = org_allbinary_media_audio_Sound.Sound;
    void init_();
    Sound[] getSoundInterfaceArray();
    void setInitialized(bool initialized);
    bool isInitialized();
}

