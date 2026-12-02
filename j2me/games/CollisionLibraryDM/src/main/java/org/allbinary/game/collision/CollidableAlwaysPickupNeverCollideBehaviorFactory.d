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
module org_allbinary_game_collision_CollidableAlwaysPickupNeverCollideBehaviorFactory;

import jall;
static import org_allbinary_game_collision_CollidableBaseBehaviorFactory;
static import org_allbinary_game_collision_CollidableAlwaysPickupNeverCollideBehavior;
static import org_allbinary_game_collision_CollidableBaseBehavior;

class CollidableAlwaysPickupNeverCollideBehaviorFactory : org_allbinary_game_collision_CollidableBaseBehaviorFactory.CollidableBaseBehaviorFactory
{
    alias CollidableBaseBehaviorFactory = org_allbinary_game_collision_CollidableBaseBehaviorFactory.CollidableBaseBehaviorFactory;
    alias CollidableAlwaysPickupNeverCollideBehavior = org_allbinary_game_collision_CollidableAlwaysPickupNeverCollideBehavior.CollidableAlwaysPickupNeverCollideBehavior;
    alias CollidableBaseBehavior = org_allbinary_game_collision_CollidableBaseBehavior.CollidableBaseBehavior;
    private CollidableAlwaysPickupNeverCollideBehavior instance;
    private static __gshared CollidableAlwaysPickupNeverCollideBehaviorFactory jcell_instanceC;
    private static ref CollidableAlwaysPickupNeverCollideBehaviorFactory instanceC() { jclinit(); return jcell_instanceC; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instanceC = new CollidableAlwaysPickupNeverCollideBehaviorFactory();
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_CollidableAlwaysPickupNeverCollideBehaviorFactory()
{
    this.instance = new CollidableAlwaysPickupNeverCollideBehavior();
}

this()
{
    this.jfields_CollidableAlwaysPickupNeverCollideBehaviorFactory();
}
    static if (__traits(hasMember, org_allbinary_game_collision_CollidableBaseBehaviorFactory.CollidableBaseBehaviorFactory, "createBehavior") && __traits(getOverloads, org_allbinary_game_collision_CollidableBaseBehaviorFactory.CollidableBaseBehaviorFactory, "createBehavior").length > 0) alias createBehavior = org_allbinary_game_collision_CollidableBaseBehaviorFactory.CollidableBaseBehaviorFactory.createBehavior;
    

    static CollidableAlwaysPickupNeverCollideBehaviorFactory getInstance()
    {
        return CollidableAlwaysPickupNeverCollideBehaviorFactory.instanceC;
    }
    

    override CollidableBaseBehavior createBehavior()
    {
        return this.instance;
    }
}

