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
module org_allbinary_game_ag_layer_hud_basic_HudResources;

import jall;

class HudResources : JObjectBase
{
    string RESOURCE_LIFE = "/hud_life_10_by_10.png";
    string RESOURCE_HEALTH = "/hud_health_10_by_10.png";
    private static __gshared HudResources jcell_instance;
    private static ref HudResources instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new HudResources();
}
    

    static HudResources getInstance()
    {
        return HudResources.instance;
    }
    

    this()
    {
    }
}

