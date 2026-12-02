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
module org_allbinary_game_layer_weapon_CollidableDamageWeaponBehavior;

import jall;
static import org_allbinary_game_collision_CollidableHelperFactory;
static import org_allbinary_game_collision_CollidableInterfaceCompositeInterface;
static import org_allbinary_game_collision_CollisionHelper;
static import org_allbinary_game_collision_CollisionType;
static import org_allbinary_game_collision_CollisionTypeFactory;
static import org_allbinary_game_combat_damage_DamageableInterface;
static import org_allbinary_game_layer_CollidableCompositeLayer;
static import org_allbinary_game_layer_special_CollidableDestroyableDamageableBehavior;
static import org_allbinary_layer_AllBinaryLayer;

class CollidableDamageWeaponBehavior : org_allbinary_game_layer_special_CollidableDestroyableDamageableBehavior.CollidableDestroyableDamageableBehavior
{
    alias CollidableHelperFactory = org_allbinary_game_collision_CollidableHelperFactory.CollidableHelperFactory;
    alias CollidableInterfaceCompositeInterface = org_allbinary_game_collision_CollidableInterfaceCompositeInterface.CollidableInterfaceCompositeInterface;
    alias CollisionHelper = org_allbinary_game_collision_CollisionHelper.CollisionHelper;
    alias CollisionType = org_allbinary_game_collision_CollisionType.CollisionType;
    alias CollisionTypeFactory = org_allbinary_game_collision_CollisionTypeFactory.CollisionTypeFactory;
    alias DamageableInterface = org_allbinary_game_combat_damage_DamageableInterface.DamageableInterface;
    alias CollidableCompositeLayer = org_allbinary_game_layer_CollidableCompositeLayer.CollidableCompositeLayer;
    alias CollidableDestroyableDamageableBehavior = org_allbinary_game_layer_special_CollidableDestroyableDamageableBehavior.CollidableDestroyableDamageableBehavior;
    alias AllBinaryLayer = org_allbinary_layer_AllBinaryLayer.AllBinaryLayer;
    private bool collided;
    CollisionHelper collisionHelper;
    static if (__traits(hasMember, org_allbinary_game_layer_special_CollidableDestroyableDamageableBehavior.CollidableDestroyableDamageableBehavior, "isCollision") && __traits(getOverloads, org_allbinary_game_layer_special_CollidableDestroyableDamageableBehavior.CollidableDestroyableDamageableBehavior, "isCollision").length > 0) alias isCollision = org_allbinary_game_layer_special_CollidableDestroyableDamageableBehavior.CollidableDestroyableDamageableBehavior.isCollision;
    static if (__traits(hasMember, org_allbinary_game_layer_special_CollidableDestroyableDamageableBehavior.CollidableDestroyableDamageableBehavior, "collide") && __traits(getOverloads, org_allbinary_game_layer_special_CollidableDestroyableDamageableBehavior.CollidableDestroyableDamageableBehavior, "collide").length > 0) alias collide = org_allbinary_game_layer_special_CollidableDestroyableDamageableBehavior.CollidableDestroyableDamageableBehavior.collide;
    static if (__traits(hasMember, org_allbinary_game_layer_special_CollidableDestroyableDamageableBehavior.CollidableDestroyableDamageableBehavior, "isCollisionInterface") && __traits(getOverloads, org_allbinary_game_layer_special_CollidableDestroyableDamageableBehavior.CollidableDestroyableDamageableBehavior, "isCollisionInterface").length > 0) alias isCollisionInterface = org_allbinary_game_layer_special_CollidableDestroyableDamageableBehavior.CollidableDestroyableDamageableBehavior.isCollisionInterface;
    static if (__traits(hasMember, org_allbinary_game_layer_special_CollidableDestroyableDamageableBehavior.CollidableDestroyableDamageableBehavior, "collideInterface") && __traits(getOverloads, org_allbinary_game_layer_special_CollidableDestroyableDamageableBehavior.CollidableDestroyableDamageableBehavior, "collideInterface").length > 0) alias collideInterface = org_allbinary_game_layer_special_CollidableDestroyableDamageableBehavior.CollidableDestroyableDamageableBehavior.collideInterface;
    static if (__traits(hasMember, org_allbinary_game_layer_special_CollidableDestroyableDamageableBehavior.CollidableDestroyableDamageableBehavior, "getCollisionTypeWith") && __traits(getOverloads, org_allbinary_game_layer_special_CollidableDestroyableDamageableBehavior.CollidableDestroyableDamageableBehavior, "getCollisionTypeWith").length > 0) alias getCollisionTypeWith = org_allbinary_game_layer_special_CollidableDestroyableDamageableBehavior.CollidableDestroyableDamageableBehavior.getCollisionTypeWith;
    

    this(bool collidable)
    {
        super(collidable);
        this.setCollided(false);
        this.setCollidable(true);
        this.collisionHelper = CollidableHelperFactory.getInstance();
    }
    

    void init_(AllBinaryLayer sourceLayerInterface)
    {
        this.setCollided(false);
        this.collisionHelper.setOwnerLayerInterface(sourceLayerInterface);
    }
    

    override bool isCollision(CollidableCompositeLayer ownerLayer, CollidableCompositeLayer collisionLayer)
    {
        if (this.collisionHelper.isCollidable(collisionLayer)) {
            if (ownerLayer.getGroupInterface()[0] != collisionLayer.getGroupInterface()[0]) {
                return super.isCollision(ownerLayer, collisionLayer);
            }
        }
        return false;
    }
    

    override void collide(CollidableCompositeLayer ownerLayer, CollidableCompositeLayer collisionLayer)
    {
        super.collide(ownerLayer, collisionLayer);
        this.collided = true;
    }
    

    override bool isCollisionInterface(CollidableCompositeLayer ownerLayer, CollidableInterfaceCompositeInterface collidableInterfaceCompositeInterface)
    {
        if (this.collisionHelper.isCollidable(jcast!(CollidableCompositeLayer)(collidableInterfaceCompositeInterface))) {
            AllBinaryLayer layerInterface = jcast!(AllBinaryLayer)(collidableInterfaceCompositeInterface);
            if (ownerLayer.getGroupInterface()[0] != layerInterface.getGroupInterface()[0]) {
                if (this.layerCollisionUtil.isCollision(ownerLayer, layerInterface)) {
                    return true;
                }
            }
        }
        return false;
    }
    

    override void collideInterface(CollidableCompositeLayer ownerLayer, CollidableInterfaceCompositeInterface collidableInterfaceCompositeInterface)
    {
        this.damageUtil.process(jcast!(DamageableInterface)(ownerLayer), jcast!(DamageableInterface)(collidableInterfaceCompositeInterface));
        this.collided = true;
    }
    

    override CollisionType getCollisionTypeWith(AllBinaryLayer layerInterface)
    {
        return CollisionTypeFactory.getInstance().COLLISION;
    }
    

    bool isCollided()
    {
        return this.collided;
    }
    

    private void setCollided(bool collided)
    {
        this.collided = collided;
    }
}

