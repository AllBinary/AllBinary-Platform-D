/*
 * 
 * To change this license header, choose License Headers in Project Properties. 
 * To change this template file, choose Tools | Templates 
 * and open the template in the editor.  
 */
// Generated Code Do Not Modify
module org_allbinary_game_multiplayer_layer_RemoteInfo;

import jall;
static import org_allbinary_logic_string_StringUtil;

class RemoteInfo : JObjectBase
{
    alias StringUtil = org_allbinary_logic_string_StringUtil.StringUtil;
    enum int NEW_PLAYER_ID = 0;
    private static __gshared RemoteInfo jcell_REMOTE_INFO;
    static ref RemoteInfo REMOTE_INFO() { jclinit(); return jcell_REMOTE_INFO; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_REMOTE_INFO = new RemoteInfo(StringUtil.getInstance().EMPTY_STRING, -1, -1, RemoteInfo.NEW_PLAYER_ID);
}
    

    this(string username, int actorSessionId, int playerInputId, int id)
    {
    }
}

