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
module org_allbinary_game_combat_damage_DamageFloaters;

import jall;
static import org_allbinary_graphics_paint_Paintable;

class DamageFloaters : org_allbinary_graphics_paint_Paintable.Paintable
{
    alias Paintable = org_allbinary_graphics_paint_Paintable.Paintable;
    private static __gshared DamageFloaters jcell_SINGLETON;
    private static ref DamageFloaters SINGLETON() { jclinit(); return jcell_SINGLETON; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_SINGLETON = new DamageFloaters();
}
    

    static DamageFloaters getInstance()
    {
        return DamageFloaters.SINGLETON;
    }
    

    void add(int damage)
    {
    }
}

