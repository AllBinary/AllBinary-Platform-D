/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2003 AllBinary 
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
module org_allbinary_game_layer_CollidableRTSBehavior;

import jall;
static import org_allbinary_game_collision_CollisionType;
static import org_allbinary_game_collision_CollisionTypeFactory;
static import org_allbinary_game_layer_special_CollidableDestroyableDamageableBehavior;
static import org_allbinary_game_layer_CollidableCompositeLayer;

class CollidableRTSBehavior : org_allbinary_game_layer_special_CollidableDestroyableDamageableBehavior.CollidableDestroyableDamageableBehavior
{
    alias CollisionType = org_allbinary_game_collision_CollisionType.CollisionType;
    alias CollisionTypeFactory = org_allbinary_game_collision_CollisionTypeFactory.CollisionTypeFactory;
    alias CollidableDestroyableDamageableBehavior = org_allbinary_game_layer_special_CollidableDestroyableDamageableBehavior.CollidableDestroyableDamageableBehavior;
    alias CollidableCompositeLayer = org_allbinary_game_layer_CollidableCompositeLayer.CollidableCompositeLayer;
    static if (__traits(hasMember, org_allbinary_game_layer_special_CollidableDestroyableDamageableBehavior.CollidableDestroyableDamageableBehavior, "isCollision") && __traits(getOverloads, org_allbinary_game_layer_special_CollidableDestroyableDamageableBehavior.CollidableDestroyableDamageableBehavior, "isCollision").length > 0) alias isCollision = org_allbinary_game_layer_special_CollidableDestroyableDamageableBehavior.CollidableDestroyableDamageableBehavior.isCollision;
    static if (__traits(hasMember, org_allbinary_game_layer_special_CollidableDestroyableDamageableBehavior.CollidableDestroyableDamageableBehavior, "collide") && __traits(getOverloads, org_allbinary_game_layer_special_CollidableDestroyableDamageableBehavior.CollidableDestroyableDamageableBehavior, "collide").length > 0) alias collide = org_allbinary_game_layer_special_CollidableDestroyableDamageableBehavior.CollidableDestroyableDamageableBehavior.collide;
    

    this(bool collidable)
    {
        super(collidable);
    }
    

    override bool isCollision(CollidableCompositeLayer ownerLayer, CollidableCompositeLayer collidableInterfaceCompositeInterface)
    {
        CollisionTypeFactory collisionTypeFactory = CollisionTypeFactory.getInstance();
        CollisionType collisionType = collidableInterfaceCompositeInterface.getCollidableInferface().getCollisionTypeWith(ownerLayer);
        if (collisionType is collisionTypeFactory.PICKUP) {
        } else if (collisionType is collisionTypeFactory.COLLISION) {
            return super.isCollision(ownerLayer, collidableInterfaceCompositeInterface);
        } else {
            if (collidableInterfaceCompositeInterface.getX2() <= ownerLayer.getXP() || collidableInterfaceCompositeInterface.getY2() <= ownerLayer.getYP() || collidableInterfaceCompositeInterface.getYP() >= ownerLayer.getY2() || collidableInterfaceCompositeInterface.getXP() >= ownerLayer.getX2()) {
                return false;
            } else {
                return true;
            }
        }
        return false;
    }
    

    override void collide(CollidableCompositeLayer ownerLayer, CollidableCompositeLayer collidableInterfaceCompositeInterface)
    {
        CollisionTypeFactory collisionTypeFactory = CollisionTypeFactory.getInstance();
        CollisionType collisionType = collidableInterfaceCompositeInterface.getCollidableInferface().getCollisionTypeWith(ownerLayer);
        if (collisionType is collisionTypeFactory.PICKUP) {
        } else if (collisionType is collisionTypeFactory.COLLISION) {
            super.collide(ownerLayer, collidableInterfaceCompositeInterface);
        } else {
            this.collideNone(ownerLayer, collidableInterfaceCompositeInterface);
        }
    }
    

    void collideNone(CollidableCompositeLayer ownerLayer, CollidableCompositeLayer collidableInterface)
    {
    }
}

