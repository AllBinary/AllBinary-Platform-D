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
module org_allbinary_game_layer_special_CollidableCharacterBehavior;

import jall;
static import org_allbinary_game_collision_CollidableInterfaceCompositeInterface;
static import org_allbinary_game_collision_CollisionType;
static import org_allbinary_game_collision_CollisionTypeFactory;
static import org_allbinary_game_layer_CollidableCompositeLayer;
static import org_allbinary_game_layer_pickup_PickedUpLayerInterface;
static import org_allbinary_logic_communication_log_ForcedLogUtil;
static import org_allbinary_game_layer_special_CollidableDestroyableDamageableBehavior;
static import org_allbinary_game_layer_special_CollidableDestroyableDamageableLayer;

class CollidableCharacterBehavior : org_allbinary_game_layer_special_CollidableDestroyableDamageableBehavior.CollidableDestroyableDamageableBehavior
{
    alias CollidableInterfaceCompositeInterface = org_allbinary_game_collision_CollidableInterfaceCompositeInterface.CollidableInterfaceCompositeInterface;
    alias CollisionType = org_allbinary_game_collision_CollisionType.CollisionType;
    alias CollisionTypeFactory = org_allbinary_game_collision_CollisionTypeFactory.CollisionTypeFactory;
    alias CollidableCompositeLayer = org_allbinary_game_layer_CollidableCompositeLayer.CollidableCompositeLayer;
    alias PickedUpLayerInterface = org_allbinary_game_layer_pickup_PickedUpLayerInterface.PickedUpLayerInterface;
    alias ForcedLogUtil = org_allbinary_logic_communication_log_ForcedLogUtil.ForcedLogUtil;
    alias CollidableDestroyableDamageableBehavior = org_allbinary_game_layer_special_CollidableDestroyableDamageableBehavior.CollidableDestroyableDamageableBehavior;
    alias CollidableDestroyableDamageableLayer = org_allbinary_game_layer_special_CollidableDestroyableDamageableLayer.CollidableDestroyableDamageableLayer;
    static if (__traits(hasMember, org_allbinary_game_layer_special_CollidableDestroyableDamageableBehavior.CollidableDestroyableDamageableBehavior, "collide") && __traits(getOverloads, org_allbinary_game_layer_special_CollidableDestroyableDamageableBehavior.CollidableDestroyableDamageableBehavior, "collide").length > 0) alias collide = org_allbinary_game_layer_special_CollidableDestroyableDamageableBehavior.CollidableDestroyableDamageableBehavior.collide;
    static if (__traits(hasMember, org_allbinary_game_layer_special_CollidableDestroyableDamageableBehavior.CollidableDestroyableDamageableBehavior, "collideInterface") && __traits(getOverloads, org_allbinary_game_layer_special_CollidableDestroyableDamageableBehavior.CollidableDestroyableDamageableBehavior, "collideInterface").length > 0) alias collideInterface = org_allbinary_game_layer_special_CollidableDestroyableDamageableBehavior.CollidableDestroyableDamageableBehavior.collideInterface;
    

    this(bool collidable)
    {
        super(collidable);
    }
    

    override void collide(CollidableCompositeLayer ownerLayer, CollidableCompositeLayer collidableInterfaceCompositeInterface)
    {
        CollisionTypeFactory collisionTypeFactory = CollisionTypeFactory.getInstance();
        CollisionType collisionType = collidableInterfaceCompositeInterface.getCollidableInferface().getCollisionTypeWith(ownerLayer);
        if (collisionType is collisionTypeFactory.PICKUP) {
            CollidableDestroyableDamageableLayer collidableDestroyableDamageableLayer = jcast!(CollidableDestroyableDamageableLayer)(ownerLayer);
            collidableDestroyableDamageableLayer.getPickupBehavior().doPickupLayer(jcast!(PickedUpLayerInterface)(collidableInterfaceCompositeInterface));
        } else {
            super.collide(ownerLayer, collidableInterfaceCompositeInterface);
        }
    }
    

    override void collideInterface(CollidableCompositeLayer ownerLayer, CollidableInterfaceCompositeInterface collidableInterfaceCompositeInterface)
    {
        ForcedLogUtil.log(this.commonStrings.NOT_IMPLEMENTED, this);
    }
}

