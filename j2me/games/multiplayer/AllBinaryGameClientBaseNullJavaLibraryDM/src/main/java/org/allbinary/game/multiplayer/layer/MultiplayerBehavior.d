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
module org_allbinary_game_multiplayer_layer_MultiplayerBehavior;

import jall;
static import org_allbinary_logic_string_StringUtil;

class MultiplayerBehavior : JObjectBase
{
    alias StringUtil = org_allbinary_logic_string_StringUtil.StringUtil;
    private static __gshared MultiplayerBehavior jcell_NULL_MULTIPLAYER_BEHAVIOR;
    static ref MultiplayerBehavior NULL_MULTIPLAYER_BEHAVIOR() { jclinit(); return jcell_NULL_MULTIPLAYER_BEHAVIOR; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_NULL_MULTIPLAYER_BEHAVIOR = new MultiplayerBehavior(StringUtil.getInstance().EMPTY_STRING);
}
    

    this(string username)
    {
    }
    

    void startTick()
    {
    }
    

    void endTick()
    {
    }
    

    long getApproximateElapsed()
    {
        return 0L;
    }
}

