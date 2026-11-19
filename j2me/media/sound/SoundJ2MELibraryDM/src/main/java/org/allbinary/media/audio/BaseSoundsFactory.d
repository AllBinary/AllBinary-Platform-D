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
module org_allbinary_media_audio_BaseSoundsFactory;

import jall;
static import org_allbinary_media_audio_SoundsFactoryInterface;
static import org_allbinary_media_audio_Sound;

class BaseSoundsFactory : JObjectBase, org_allbinary_media_audio_SoundsFactoryInterface.SoundsFactoryInterface
{
    alias SoundsFactoryInterface = org_allbinary_media_audio_SoundsFactoryInterface.SoundsFactoryInterface;
    alias Sound = org_allbinary_media_audio_Sound.Sound;
    private bool initialized;
    

    void init_()
    {
    }
    

    Sound[] getSoundInterfaceArray()
    {
        return new Sound[](0);
    }
    

    void setInitialized(bool initialized)
    {
        this.initialized = initialized;
    }
    

    bool isInitialized()
    {
        return this.initialized;
    }
}

