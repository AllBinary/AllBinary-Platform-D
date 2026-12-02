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
module org_allbinary_game_layer_weapon_CollidableWeaponBehavior;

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
static import org_allbinary_logic_NullUtil;

class CollidableWeaponBehavior : org_allbinary_game_layer_special_CollidableDestroyableDamageableBehavior.CollidableDestroyableDamageableBehavior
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
    alias NullUtil = org_allbinary_logic_NullUtil.NullUtil;
    private bool collided;
    CollisionHelper collisionHelper;
    private static __gshared JObject jcell_NULL_COLLIDABLE_WEAPON_BEHAVIOR;
    private static ref JObject NULL_COLLIDABLE_WEAPON_BEHAVIOR() { jclinit(); return jcell_NULL_COLLIDABLE_WEAPON_BEHAVIOR; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_NULL_COLLIDABLE_WEAPON_BEHAVIOR = NullUtil.getInstance().NULL_OBJECT;
}
    static if (__traits(hasMember, org_allbinary_game_layer_special_CollidableDestroyableDamageableBehavior.CollidableDestroyableDamageableBehavior, "isCollision") && __traits(getOverloads, org_allbinary_game_layer_special_CollidableDestroyableDamageableBehavior.CollidableDestroyableDamageableBehavior, "isCollision").length > 0) alias isCollision = org_allbinary_game_layer_special_CollidableDestroyableDamageableBehavior.CollidableDestroyableDamageableBehavior.isCollision;
    static if (__traits(hasMember, org_allbinary_game_layer_special_CollidableDestroyableDamageableBehavior.CollidableDestroyableDamageableBehavior, "collide") && __traits(getOverloads, org_allbinary_game_layer_special_CollidableDestroyableDamageableBehavior.CollidableDestroyableDamageableBehavior, "collide").length > 0) alias collide = org_allbinary_game_layer_special_CollidableDestroyableDamageableBehavior.CollidableDestroyableDamageableBehavior.collide;
    static if (__traits(hasMember, org_allbinary_game_layer_special_CollidableDestroyableDamageableBehavior.CollidableDestroyableDamageableBehavior, "isCollisionInterface") && __traits(getOverloads, org_allbinary_game_layer_special_CollidableDestroyableDamageableBehavior.CollidableDestroyableDamageableBehavior, "isCollisionInterface").length > 0) alias isCollisionInterface = org_allbinary_game_layer_special_CollidableDestroyableDamageableBehavior.CollidableDestroyableDamageableBehavior.isCollisionInterface;
    static if (__traits(hasMember, org_allbinary_game_layer_special_CollidableDestroyableDamageableBehavior.CollidableDestroyableDamageableBehavior, "collideInterface") && __traits(getOverloads, org_allbinary_game_layer_special_CollidableDestroyableDamageableBehavior.CollidableDestroyableDamageableBehavior, "collideInterface").length > 0) alias collideInterface = org_allbinary_game_layer_special_CollidableDestroyableDamageableBehavior.CollidableDestroyableDamageableBehavior.collideInterface;
    static if (__traits(hasMember, org_allbinary_game_layer_special_CollidableDestroyableDamageableBehavior.CollidableDestroyableDamageableBehavior, "getCollisionTypeWith") && __traits(getOverloads, org_allbinary_game_layer_special_CollidableDestroyableDamageableBehavior.CollidableDestroyableDamageableBehavior, "getCollisionTypeWith").length > 0) alias getCollisionTypeWith = org_allbinary_game_layer_special_CollidableDestroyableDamageableBehavior.CollidableDestroyableDamageableBehavior.getCollisionTypeWith;
    

    static CollidableWeaponBehavior getNullInstance()
    {
        if (CollidableWeaponBehavior.NULL_COLLIDABLE_WEAPON_BEHAVIOR is NullUtil.getInstance().NULL_OBJECT) {
            CollidableWeaponBehavior.NULL_COLLIDABLE_WEAPON_BEHAVIOR = new CollidableWeaponBehavior(false);
        }
        return jcast!(CollidableWeaponBehavior)(CollidableWeaponBehavior.NULL_COLLIDABLE_WEAPON_BEHAVIOR);
    }
    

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
        DamageableInterface ownerDamageableInterface = jcast!(DamageableInterface)(ownerLayer);
        DamageableInterface damageableInterface = jcast!(DamageableInterface)(collidableInterfaceCompositeInterface);
        this.damageUtil.process(ownerDamageableInterface, damageableInterface);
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

