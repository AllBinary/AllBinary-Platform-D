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
module org_allbinary_game_combat_damage_DamageUtil;

import jall;
static import org_allbinary_game_layer_CollidableCompositeLayer;
static import org_allbinary_game_layer_special_CollidableDestroyableDamageableLayer;
static import org_allbinary_logic_communication_log_LogUtil;
static import org_allbinary_logic_string_StringMaker;
static import org_allbinary_game_combat_damage_DamageableInterface;

class DamageUtil : JObjectBase
{
    alias CollidableCompositeLayer = org_allbinary_game_layer_CollidableCompositeLayer.CollidableCompositeLayer;
    alias CollidableDestroyableDamageableLayer = org_allbinary_game_layer_special_CollidableDestroyableDamageableLayer.CollidableDestroyableDamageableLayer;
    alias LogUtil = org_allbinary_logic_communication_log_LogUtil.LogUtil;
    alias StringMaker = org_allbinary_logic_string_StringMaker.StringMaker;
    alias DamageableInterface = org_allbinary_game_combat_damage_DamageableInterface.DamageableInterface;
    LogUtil logUtil;
    string COLLIDE = "collide";
    private static __gshared DamageUtil jcell_instance;
    private static ref DamageUtil instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new DamageUtil();
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_DamageUtil()
{
    this.logUtil = LogUtil.getInstance();
}
    

    static DamageUtil getInstance()
    {
        return DamageUtil.instance;
    }
    

    this()
    {
        this.jfields_DamageUtil();
    }
    

    void process(DamageableInterface damageableInterface, DamageableInterface damageableInterface2)
    {
        damageableInterface.damage(damageableInterface2.getDamage(0), 0);
    }
    

    void debugDamage(CollidableCompositeLayer collidableInterfaceCompositeInterface1, CollidableCompositeLayer collidableInterfaceCompositeInterface)
    {
        CollidableDestroyableDamageableLayer collidableDestroyableDamageableLayer = jcast!(CollidableDestroyableDamageableLayer)(collidableInterfaceCompositeInterface);
        int damage = collidableDestroyableDamageableLayer.getDamage(0);
        if (damage > 20000) {
            StringMaker stringBuffer = new StringMaker();
            stringBuffer.append("Collision ");
            stringBuffer.append(jstr(collidableInterfaceCompositeInterface1));
            stringBuffer.append(" with: ");
            stringBuffer.append(jstr(collidableInterfaceCompositeInterface));
            stringBuffer.append(" damage: ");
            stringBuffer.appendint(damage);
            this.logUtil.putF(jstr(stringBuffer), collidableInterfaceCompositeInterface1, this.COLLIDE);
        }
    }
}

