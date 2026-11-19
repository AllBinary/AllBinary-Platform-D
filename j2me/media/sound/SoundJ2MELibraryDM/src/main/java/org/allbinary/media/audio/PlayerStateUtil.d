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
module org_allbinary_media_audio_PlayerStateUtil;

import jall;
static import javax_microedition_media_Player;
static import org_allbinary_string_CommonStrings;

class PlayerStateUtil : JObjectBase
{
    alias Player = javax_microedition_media_Player.Player;
    alias CommonStrings = org_allbinary_string_CommonStrings.CommonStrings;
    private CommonStrings commonStrings;
    string UNREALIZED = "UNREALIZED";
    string REALIZED = "REALIZED";
    string PREFETCHED = "PREFETCHED";
    string STARTED = "STARTED";
    string CLOSED = "CLOSED";
    private static __gshared PlayerStateUtil jcell_instance;
    private static ref PlayerStateUtil instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new PlayerStateUtil();
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_PlayerStateUtil()
{
    this.commonStrings = CommonStrings.getInstance();
}

this()
{
    this.jfields_PlayerStateUtil();
}
    

    static PlayerStateUtil getInstance()
    {
        return PlayerStateUtil.instance;
    }
    

    string convert(int state)
    {
        if (state == Player.UNREALIZED) {
            return this.UNREALIZED;
        } else if (state == Player.REALIZED) {
            return this.REALIZED;
        } else if (state == Player.PREFETCHED) {
            return this.PREFETCHED;
        } else if (state == Player.STARTED) {
            return this.STARTED;
        } else if (state == Player.CLOSED) {
            return this.CLOSED;
        }
        return this.commonStrings.UNKNOWN;
    }
}

