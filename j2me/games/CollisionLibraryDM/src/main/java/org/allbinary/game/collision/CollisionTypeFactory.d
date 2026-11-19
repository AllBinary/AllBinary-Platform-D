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
module org_allbinary_game_collision_CollisionTypeFactory;

import jall;
static import org_allbinary_game_collision_CollisionType;

class CollisionTypeFactory : JObjectBase
{
    alias CollisionType = org_allbinary_game_collision_CollisionType.CollisionType;
    CollisionType NONE;
    CollisionType DAMAGE;
    CollisionType PICKUP;
    CollisionType COLLISION;
    private static __gshared CollisionTypeFactory jcell_SINGLETON;
    private static ref CollisionTypeFactory SINGLETON() { jclinit(); return jcell_SINGLETON; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_SINGLETON = new CollisionTypeFactory();
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_CollisionTypeFactory()
{
    this.NONE = new CollisionType("None");
    this.DAMAGE = new CollisionType("Damage");
    this.PICKUP = new CollisionType("Pickup");
    this.COLLISION = new CollisionType("Collision");
}

this()
{
    this.jfields_CollisionTypeFactory();
}
    

    static CollisionTypeFactory getInstance()
    {
        return CollisionTypeFactory.SINGLETON;
    }
}

