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
module org_allbinary_game_combat_CombatBaseBehavior;

import jall;
static import org_allbinary_game_combat_damage_DamageableBaseBehavior;
static import org_allbinary_game_combat_destroy_DestroyableBaseBehavior;

class CombatBaseBehavior : JObjectBase
{
    alias DamageableBaseBehavior = org_allbinary_game_combat_damage_DamageableBaseBehavior.DamageableBaseBehavior;
    alias DestroyableBaseBehavior = org_allbinary_game_combat_destroy_DestroyableBaseBehavior.DestroyableBaseBehavior;
    private DamageableBaseBehavior damageableBaseBehavior;
    private DestroyableBaseBehavior destroyableBaseBehavior;
    private bool readyForExplosion;
    private static __gshared CombatBaseBehavior jcell_NULL_COMBAT_BEHAVIOR;
    static ref CombatBaseBehavior NULL_COMBAT_BEHAVIOR() { jclinit(); return jcell_NULL_COMBAT_BEHAVIOR; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_NULL_COMBAT_BEHAVIOR = new CombatBaseBehavior(DamageableBaseBehavior.getInstance(), DestroyableBaseBehavior.getInstance());
}
    

    this(DamageableBaseBehavior damageableBaseBehavior, DestroyableBaseBehavior destroyableBaseBehavior)
    {
        this.damageableBaseBehavior = damageableBaseBehavior;
        this.destroyableBaseBehavior = destroyableBaseBehavior;
    }
    

    DamageableBaseBehavior getDamageableBaseBehavior()
    {
        return this.damageableBaseBehavior;
    }
    

    DestroyableBaseBehavior getDestroyableBaseBehavior()
    {
        return this.destroyableBaseBehavior;
    }
    

    final bool isReadyForExplosion()
    {
        return this.readyForExplosion;
    }
    

    final void setReadyForExplosion(bool readyForExplosion)
    {
        this.readyForExplosion = readyForExplosion;
    }
}

