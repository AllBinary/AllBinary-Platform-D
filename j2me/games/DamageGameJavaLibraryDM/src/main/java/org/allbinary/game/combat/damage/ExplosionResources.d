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
module org_allbinary_game_combat_damage_ExplosionResources;

import jall;

class ExplosionResources : JObjectBase
{
    string EXPLOSION_90_RESOURCE = "/explosion_sprite_90_by_90.png";
    string EXPLOSION_60_RESOURCE = "/explosion_sprite_60_by_60.png";
    string HALF_EXPLOSION_RESOURCE = "/explosion_sprite_30_by_30.png";
    string THIRD_EXPLOSION_RESOURCE = "/explosion_sprite_15_by_15.png";
    private static __gshared ExplosionResources jcell_instance;
    private static ref ExplosionResources instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new ExplosionResources();
}
    

    static ExplosionResources getInstance()
    {
        return ExplosionResources.instance;
    }
    

    this()
    {
    }
}

