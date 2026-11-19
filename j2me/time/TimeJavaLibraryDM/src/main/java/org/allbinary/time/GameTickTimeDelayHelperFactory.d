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
module org_allbinary_time_GameTickTimeDelayHelperFactory;

import jall;
static import org_allbinary_time_GameTickTimeDelayHelper;

class GameTickTimeDelayHelperFactory : JObjectBase
{
    alias GameTickTimeDelayHelper = org_allbinary_time_GameTickTimeDelayHelper.GameTickTimeDelayHelper;
    private static __gshared GameTickTimeDelayHelper jcell_instance;
    private static ref GameTickTimeDelayHelper instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new GameTickTimeDelayHelper(-1);
}
    

    static GameTickTimeDelayHelper getInstance()
    {
        return GameTickTimeDelayHelperFactory.instance;
    }
    

    this()
    {
    }
}

