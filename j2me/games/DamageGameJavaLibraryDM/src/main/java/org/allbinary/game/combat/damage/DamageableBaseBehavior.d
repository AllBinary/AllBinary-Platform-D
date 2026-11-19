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
module org_allbinary_game_combat_damage_DamageableBaseBehavior;

import jall;
static import org_allbinary_game_combat_damage_DamageableInterface;

class DamageableBaseBehavior : JObjectBase, org_allbinary_game_combat_damage_DamageableInterface.DamageableInterface
{
    alias DamageableInterface = org_allbinary_game_combat_damage_DamageableInterface.DamageableInterface;
    private static __gshared DamageableBaseBehavior jcell_instance;
    private static ref DamageableBaseBehavior instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new DamageableBaseBehavior();
}
    

    static DamageableBaseBehavior getInstance()
    {
        return DamageableBaseBehavior.instance;
    }
    

    string getName()
    {
        return jclassName(this);
    }
    

    void damage(int damage, int damageType)
    {
    }
    

    int getDamage(int damageType)
    {
        return 6000;
    }
}

