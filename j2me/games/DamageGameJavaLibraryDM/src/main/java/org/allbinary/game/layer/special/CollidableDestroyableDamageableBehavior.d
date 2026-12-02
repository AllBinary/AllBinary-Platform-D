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
module org_allbinary_game_layer_special_CollidableDestroyableDamageableBehavior;

import jall;
static import org_allbinary_game_collision_CollidableBaseBehavior;
static import org_allbinary_game_collision_CollidableInterfaceCompositeInterface;
static import org_allbinary_game_combat_damage_DamageUtil;
static import org_allbinary_game_layer_CollidableCompositeLayer;
static import org_allbinary_logic_communication_log_ForcedLogUtil;
static import org_allbinary_game_layer_special_CollidableDestroyableDamageableLayer;

class CollidableDestroyableDamageableBehavior : org_allbinary_game_collision_CollidableBaseBehavior.CollidableBaseBehavior
{
    alias CollidableBaseBehavior = org_allbinary_game_collision_CollidableBaseBehavior.CollidableBaseBehavior;
    alias CollidableInterfaceCompositeInterface = org_allbinary_game_collision_CollidableInterfaceCompositeInterface.CollidableInterfaceCompositeInterface;
    alias DamageUtil = org_allbinary_game_combat_damage_DamageUtil.DamageUtil;
    alias CollidableCompositeLayer = org_allbinary_game_layer_CollidableCompositeLayer.CollidableCompositeLayer;
    alias ForcedLogUtil = org_allbinary_logic_communication_log_ForcedLogUtil.ForcedLogUtil;
    alias CollidableDestroyableDamageableLayer = org_allbinary_game_layer_special_CollidableDestroyableDamageableLayer.CollidableDestroyableDamageableLayer;
    DamageUtil damageUtil;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_CollidableDestroyableDamageableBehavior()
{
    this.damageUtil = DamageUtil.getInstance();
}
    static if (__traits(hasMember, org_allbinary_game_collision_CollidableBaseBehavior.CollidableBaseBehavior, "isCollision") && __traits(getOverloads, org_allbinary_game_collision_CollidableBaseBehavior.CollidableBaseBehavior, "isCollision").length > 0) alias isCollision = org_allbinary_game_collision_CollidableBaseBehavior.CollidableBaseBehavior.isCollision;
    static if (__traits(hasMember, org_allbinary_game_collision_CollidableBaseBehavior.CollidableBaseBehavior, "collide") && __traits(getOverloads, org_allbinary_game_collision_CollidableBaseBehavior.CollidableBaseBehavior, "collide").length > 0) alias collide = org_allbinary_game_collision_CollidableBaseBehavior.CollidableBaseBehavior.collide;
    static if (__traits(hasMember, org_allbinary_game_collision_CollidableBaseBehavior.CollidableBaseBehavior, "isCollisionInterface") && __traits(getOverloads, org_allbinary_game_collision_CollidableBaseBehavior.CollidableBaseBehavior, "isCollisionInterface").length > 0) alias isCollisionInterface = org_allbinary_game_collision_CollidableBaseBehavior.CollidableBaseBehavior.isCollisionInterface;
    static if (__traits(hasMember, org_allbinary_game_collision_CollidableBaseBehavior.CollidableBaseBehavior, "collideInterface") && __traits(getOverloads, org_allbinary_game_collision_CollidableBaseBehavior.CollidableBaseBehavior, "collideInterface").length > 0) alias collideInterface = org_allbinary_game_collision_CollidableBaseBehavior.CollidableBaseBehavior.collideInterface;
    

    this(bool collidable)
    {
        super(collidable);
        this.jfields_CollidableDestroyableDamageableBehavior();
    }
    

    override bool isCollision(CollidableCompositeLayer ownerLayer, CollidableCompositeLayer collisionLayer)
    {
        if (ownerLayer.getGroupInterface()[0] != collisionLayer.getGroupInterface()[0]) {
            return super.isCollision(ownerLayer, collisionLayer);
        }
        return false;
    }
    

    override void collide(CollidableCompositeLayer ownerLayer, CollidableCompositeLayer collidableInterfaceCompositeInterface)
    {
        CollidableDestroyableDamageableLayer ownerCollidableDestroyableDamageableLayer = jcast!(CollidableDestroyableDamageableLayer)(ownerLayer);
        CollidableDestroyableDamageableLayer collidableDestroyableDamageableLayer = jcast!(CollidableDestroyableDamageableLayer)(collidableInterfaceCompositeInterface);
        ownerCollidableDestroyableDamageableLayer.damage(collidableDestroyableDamageableLayer.getDamage(0), 0);
    }
    

    override bool isCollisionInterface(CollidableCompositeLayer ownerLayer, CollidableInterfaceCompositeInterface collidableInterfaceCompositeInterface)
    {
        ForcedLogUtil.log("No Longer Used", this);
        return false;
    }
    

    override void collideInterface(CollidableCompositeLayer ownerLayer, CollidableInterfaceCompositeInterface collidableInterfaceCompositeInterface)
    {
        ForcedLogUtil.log("No Longer Used", this);
    }
}

