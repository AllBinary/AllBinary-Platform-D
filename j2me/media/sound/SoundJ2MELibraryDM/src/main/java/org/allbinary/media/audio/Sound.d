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
module org_allbinary_media_audio_Sound;

import jall;
static import javax_microedition_media_Player;
static import org_allbinary_logic_communication_log_PreLogUtil;
static import org_allbinary_string_CommonStrings;
static import org_allbinary_media_audio_SoundInterface;
static import org_allbinary_media_audio_NoPlayer;

class Sound : JObjectBase, org_allbinary_media_audio_SoundInterface.SoundInterface, Runnable
{
    alias Player = javax_microedition_media_Player.Player;
    alias PreLogUtil = org_allbinary_logic_communication_log_PreLogUtil.PreLogUtil;
    alias CommonStrings = org_allbinary_string_CommonStrings.CommonStrings;
    alias SoundInterface = org_allbinary_media_audio_SoundInterface.SoundInterface;
    alias NoPlayer = org_allbinary_media_audio_NoPlayer.NoPlayer;
    private string resource;
    Player player;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_Sound()
{
    this.player = NoPlayer.NO_PLAYER;
}
    

    this(string resource)
    {
        this.jfields_Sound();
        this.resource = resource;
    }
    

    string getResource()
    {
        return this.resource;
    }
    

    Player getPlayerP()
    {
        return this.player;
    }
    

    void setPlayerP(Player player)
    {
        this.player = player;
    }
    

    void init_()
    {
    }
    

    int getDuration()
    {
        return -1;
    }
    

    void run()
    {
        try {
            this.player.start();
        } catch (JException e) {
            CommonStrings commonStrings = CommonStrings.getInstance();
            PreLogUtil.put(commonStrings.EXCEPTION, this, commonStrings.RUN);
        }
    }
}

