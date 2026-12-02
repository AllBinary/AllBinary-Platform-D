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
module org_allbinary_game_layer_Aggression;

import jall;
static import org_allbinary_logic_math_SmallIntegerSingletonFactory;

class Aggression : JObjectBase
{
    alias SmallIntegerSingletonFactory = org_allbinary_logic_math_SmallIntegerSingletonFactory.SmallIntegerSingletonFactory;
    private Integer ram;
    private Integer projectile;
    private Integer drops;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_Aggression()
{
    this.ram = SmallIntegerSingletonFactory.getInstance().getAt(0);
    this.projectile = SmallIntegerSingletonFactory.getInstance().getAt(0);
    this.drops = SmallIntegerSingletonFactory.getInstance().getAt(0);
}
    

    this(Integer ram, Integer projectile, Integer drops)
    {
        this.jfields_Aggression();
        this.setRam(ram);
        this.setProjectile(projectile);
        this.setDrops(drops);
    }
    

    Integer getRam()
    {
        return this.ram;
    }
    

    void setRam(Integer ram)
    {
        this.ram = ram;
    }
    

    Integer getProjectile()
    {
        return this.projectile;
    }
    

    void setProjectile(Integer projectile)
    {
        this.projectile = projectile;
    }
    

    Integer getDrops()
    {
        return this.drops;
    }
    

    void setDrops(Integer drops)
    {
        this.drops = drops;
    }
}

