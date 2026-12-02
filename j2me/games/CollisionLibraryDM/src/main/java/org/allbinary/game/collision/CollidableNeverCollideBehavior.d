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
module org_allbinary_game_collision_CollidableNeverCollideBehavior;

import jall;
static import org_allbinary_game_layer_CollidableCompositeLayer;
static import org_allbinary_game_collision_CollidableBaseBehavior;
static import org_allbinary_game_collision_CollidableInterfaceCompositeInterface;

class CollidableNeverCollideBehavior : org_allbinary_game_collision_CollidableBaseBehavior.CollidableBaseBehavior
{
    alias CollidableCompositeLayer = org_allbinary_game_layer_CollidableCompositeLayer.CollidableCompositeLayer;
    alias CollidableBaseBehavior = org_allbinary_game_collision_CollidableBaseBehavior.CollidableBaseBehavior;
    alias CollidableInterfaceCompositeInterface = org_allbinary_game_collision_CollidableInterfaceCompositeInterface.CollidableInterfaceCompositeInterface;
    static if (__traits(hasMember, org_allbinary_game_collision_CollidableBaseBehavior.CollidableBaseBehavior, "isCollision") && __traits(getOverloads, org_allbinary_game_collision_CollidableBaseBehavior.CollidableBaseBehavior, "isCollision").length > 0) alias isCollision = org_allbinary_game_collision_CollidableBaseBehavior.CollidableBaseBehavior.isCollision;
    static if (__traits(hasMember, org_allbinary_game_collision_CollidableBaseBehavior.CollidableBaseBehavior, "collide") && __traits(getOverloads, org_allbinary_game_collision_CollidableBaseBehavior.CollidableBaseBehavior, "collide").length > 0) alias collide = org_allbinary_game_collision_CollidableBaseBehavior.CollidableBaseBehavior.collide;
    static if (__traits(hasMember, org_allbinary_game_collision_CollidableBaseBehavior.CollidableBaseBehavior, "collideInterface") && __traits(getOverloads, org_allbinary_game_collision_CollidableBaseBehavior.CollidableBaseBehavior, "collideInterface").length > 0) alias collideInterface = org_allbinary_game_collision_CollidableBaseBehavior.CollidableBaseBehavior.collideInterface;
    static if (__traits(hasMember, org_allbinary_game_collision_CollidableBaseBehavior.CollidableBaseBehavior, "isCollisionInterface") && __traits(getOverloads, org_allbinary_game_collision_CollidableBaseBehavior.CollidableBaseBehavior, "isCollisionInterface").length > 0) alias isCollisionInterface = org_allbinary_game_collision_CollidableBaseBehavior.CollidableBaseBehavior.isCollisionInterface;
    

    this(bool isCollidable)
    {
        super(isCollidable);
    }
    

    override bool isCollision(CollidableCompositeLayer ownerLayer, CollidableCompositeLayer allbinaryCollidableLayer)
    {
        return false;
    }
    

    override void collide(CollidableCompositeLayer ownerLayer, CollidableCompositeLayer allbinaryCollidableLayer)
    {
    }
    

    override void collideInterface(CollidableCompositeLayer ownerLayer, CollidableInterfaceCompositeInterface collidableInterfaceCompositeInterface)
    {
    }
    

    override bool isCollisionInterface(CollidableCompositeLayer ownerLayer, CollidableInterfaceCompositeInterface collidableInterfaceCompositeInterface)
    {
        return false;
    }
}

