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
module org_allbinary_game_ag_layer_pickup_life_LifeResources;

import jall;

class LifeResources : JObjectBase
{
    string RESOURCE = "life_drop_20_by_20.png";
    private static __gshared LifeResources jcell_SINGLETON;
    private static ref LifeResources SINGLETON() { jclinit(); return jcell_SINGLETON; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_SINGLETON = new LifeResources();
}
    

    this()
    {
    }
    

    static LifeResources getInstance()
    {
        return LifeResources.SINGLETON;
    }
}

