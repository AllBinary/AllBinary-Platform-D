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
module org_allbinary_media_audio_CompositeSound;

import jall;
static import org_allbinary_media_audio_Sound;
static import org_allbinary_media_audio_PlayerComposite;
static import org_allbinary_media_audio_AllBinaryMediaManager;

class CompositeSound : org_allbinary_media_audio_Sound.Sound
{
    alias Sound = org_allbinary_media_audio_Sound.Sound;
    alias PlayerComposite = org_allbinary_media_audio_PlayerComposite.PlayerComposite;
    alias AllBinaryMediaManager = org_allbinary_media_audio_AllBinaryMediaManager.AllBinaryMediaManager;
    static if (__traits(hasMember, org_allbinary_media_audio_Sound.Sound, "init_") && __traits(getOverloads, org_allbinary_media_audio_Sound.Sound, "init_").length > 0) alias init_ = org_allbinary_media_audio_Sound.Sound.init_;
    

    this(string resource)
    {
        super(resource);
    }
    

    override void init_()
    {
        this.setPlayerP(new PlayerComposite(AllBinaryMediaManager.createPlayer(this.getResource()), 570));
    }
}

