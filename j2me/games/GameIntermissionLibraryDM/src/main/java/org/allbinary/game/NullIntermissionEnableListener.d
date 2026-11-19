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
module org_allbinary_game_NullIntermissionEnableListener;

import jall;
static import org_allbinary_game_IntermissionEnableListenerInterface;

class NullIntermissionEnableListener : JObjectBase, org_allbinary_game_IntermissionEnableListenerInterface.IntermissionEnableListenerInterface
{
    alias IntermissionEnableListenerInterface = org_allbinary_game_IntermissionEnableListenerInterface.IntermissionEnableListenerInterface;
    private static __gshared IntermissionEnableListenerInterface jcell_SINGLETON;
    private static ref IntermissionEnableListenerInterface SINGLETON() { jclinit(); return jcell_SINGLETON; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_SINGLETON = new NullIntermissionEnableListener();
}
    

    static IntermissionEnableListenerInterface getInstance()
    {
        return NullIntermissionEnableListener.SINGLETON;
    }
    

    this()
    {
    }
    

    void notifyIntermission(bool enable)
    {
    }
}

