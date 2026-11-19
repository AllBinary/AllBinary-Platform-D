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
module org_allbinary_media_audio_SoundInterface;

import jall;
static import javax_microedition_media_Player;

interface SoundInterface : JObject
{
    alias Player = javax_microedition_media_Player.Player;
    string getResource();
    Player getPlayerP();
    void init_();
}

