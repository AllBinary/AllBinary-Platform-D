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
module org_allbinary_game_health_NullHealthListener;

import jall;
static import org_allbinary_game_health_HealthListenerInterface;

class NullHealthListener : JObjectBase, org_allbinary_game_health_HealthListenerInterface.HealthListenerInterface
{
    alias HealthListenerInterface = org_allbinary_game_health_HealthListenerInterface.HealthListenerInterface;
    private static __gshared NullHealthListener jcell_NULL_HEALTH_LISTENER;
    static ref NullHealthListener NULL_HEALTH_LISTENER() { jclinit(); return jcell_NULL_HEALTH_LISTENER; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_NULL_HEALTH_LISTENER = new NullHealthListener();
}
    

    void onHealthChange()
    {
    }
}

