/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2006 AllBinary 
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
module org_allbinary_game_rts_technology_UnitTechnologySingletonFactory;

import jall;

class UnitTechnologySingletonFactory : JObjectBase
{
    private int damage;
    private int health;
    private int reload;
    private int repair;
    private int speed;
    private static __gshared UnitTechnologySingletonFactory jcell_instance;
    private static ref UnitTechnologySingletonFactory instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new UnitTechnologySingletonFactory();
}
    

    static UnitTechnologySingletonFactory getInstance()
    {
        return UnitTechnologySingletonFactory.instance;
    }
    

    this()
    {
    }
    

    void init_()
    {
        this.setDamage(0);
        this.setHealth(0);
        this.setReload(0);
        this.setRepair(0);
        this.setSpeed(0);
    }
    

    int getDamage()
    {
        return this.damage;
    }
    

    void setDamage(int damage)
    {
        this.damage = damage;
    }
    

    int getHealth()
    {
        return this.health;
    }
    

    void setHealth(int health)
    {
        this.health = health;
    }
    

    int getReload()
    {
        return this.reload;
    }
    

    void setReload(int reload)
    {
        this.reload = reload;
    }
    

    int getRepair()
    {
        return this.repair;
    }
    

    void setRepair(int repair)
    {
        this.repair = repair;
    }
    

    int getSpeed()
    {
        return this.speed;
    }
    

    void setSpeed(int speed)
    {
        this.speed = speed;
    }
}

