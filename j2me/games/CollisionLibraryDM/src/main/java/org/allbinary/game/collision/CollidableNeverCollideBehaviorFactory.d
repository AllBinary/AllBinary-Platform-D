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
module org_allbinary_game_collision_CollidableNeverCollideBehaviorFactory;

import jall;
static import org_allbinary_game_collision_CollidableBaseBehaviorFactory;
static import org_allbinary_game_collision_CollidableNeverCollideBehavior;
static import org_allbinary_game_collision_CollidableBaseBehavior;

class CollidableNeverCollideBehaviorFactory : org_allbinary_game_collision_CollidableBaseBehaviorFactory.CollidableBaseBehaviorFactory
{
    alias CollidableBaseBehaviorFactory = org_allbinary_game_collision_CollidableBaseBehaviorFactory.CollidableBaseBehaviorFactory;
    alias CollidableNeverCollideBehavior = org_allbinary_game_collision_CollidableNeverCollideBehavior.CollidableNeverCollideBehavior;
    alias CollidableBaseBehavior = org_allbinary_game_collision_CollidableBaseBehavior.CollidableBaseBehavior;
    private CollidableNeverCollideBehavior instance;
    private static __gshared CollidableNeverCollideBehaviorFactory jcell_instanceC;
    private static ref CollidableNeverCollideBehaviorFactory instanceC() { jclinit(); return jcell_instanceC; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instanceC = new CollidableNeverCollideBehaviorFactory();
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_CollidableNeverCollideBehaviorFactory()
{
    this.instance = new CollidableNeverCollideBehavior(false);
}

this()
{
    this.jfields_CollidableNeverCollideBehaviorFactory();
}
    static if (__traits(hasMember, org_allbinary_game_collision_CollidableBaseBehaviorFactory.CollidableBaseBehaviorFactory, "createBehavior") && __traits(getOverloads, org_allbinary_game_collision_CollidableBaseBehaviorFactory.CollidableBaseBehaviorFactory, "createBehavior").length > 0) alias createBehavior = org_allbinary_game_collision_CollidableBaseBehaviorFactory.CollidableBaseBehaviorFactory.createBehavior;
    

    static CollidableNeverCollideBehaviorFactory getInstance()
    {
        return CollidableNeverCollideBehaviorFactory.instanceC;
    }
    

    override CollidableBaseBehavior createBehavior()
    {
        return this.instance;
    }
}

