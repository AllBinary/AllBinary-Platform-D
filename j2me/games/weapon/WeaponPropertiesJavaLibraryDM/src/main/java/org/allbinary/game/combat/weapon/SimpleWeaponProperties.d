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
module org_allbinary_game_combat_weapon_SimpleWeaponProperties;

import jall;

class SimpleWeaponProperties : JObjectBase
{
    private int damage;
    private short dissipation;
    private int range;
    

    void set(SimpleWeaponProperties simpleWeaponProperties)
    {
        this.setDamage(simpleWeaponProperties.getDamage());
        this.setDissipation(simpleWeaponProperties.getDissipation());
        this.setRange(simpleWeaponProperties.getRange());
    }
    

    void setDamage(int damage)
    {
        this.damage = damage;
    }
    

    int getDamage()
    {
        return this.damage;
    }
    

    void setDissipation(short dissipation)
    {
        this.dissipation = dissipation;
    }
    

    short getDissipation()
    {
        return this.dissipation;
    }
    

    int getRange()
    {
        return this.range;
    }
    

    void setRange(int range)
    {
        this.range = range;
    }
}

