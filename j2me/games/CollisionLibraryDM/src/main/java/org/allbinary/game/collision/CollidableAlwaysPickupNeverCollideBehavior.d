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
module org_allbinary_game_collision_CollidableAlwaysPickupNeverCollideBehavior;

import jall;
static import org_allbinary_layer_AllBinaryLayer;
static import org_allbinary_game_collision_CollidableNeverCollideBehavior;
static import org_allbinary_game_collision_CollisionTypeFactory;
static import org_allbinary_game_collision_CollisionType;

class CollidableAlwaysPickupNeverCollideBehavior : org_allbinary_game_collision_CollidableNeverCollideBehavior.CollidableNeverCollideBehavior
{
    alias AllBinaryLayer = org_allbinary_layer_AllBinaryLayer.AllBinaryLayer;
    alias CollidableNeverCollideBehavior = org_allbinary_game_collision_CollidableNeverCollideBehavior.CollidableNeverCollideBehavior;
    alias CollisionTypeFactory = org_allbinary_game_collision_CollisionTypeFactory.CollisionTypeFactory;
    alias CollisionType = org_allbinary_game_collision_CollisionType.CollisionType;
    static if (__traits(hasMember, org_allbinary_game_collision_CollidableNeverCollideBehavior.CollidableNeverCollideBehavior, "getCollisionTypeWith") && __traits(getOverloads, org_allbinary_game_collision_CollidableNeverCollideBehavior.CollidableNeverCollideBehavior, "getCollisionTypeWith").length > 0) alias getCollisionTypeWith = org_allbinary_game_collision_CollidableNeverCollideBehavior.CollidableNeverCollideBehavior.getCollisionTypeWith;
    

    this()
    {
        super(true);
    }
    

    override CollisionType getCollisionTypeWith(AllBinaryLayer layerInterface)
    {
        return CollisionTypeFactory.getInstance().PICKUP;
    }
}

