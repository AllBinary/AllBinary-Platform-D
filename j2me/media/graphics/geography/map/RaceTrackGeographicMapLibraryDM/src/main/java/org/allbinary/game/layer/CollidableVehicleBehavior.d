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
module org_allbinary_game_layer_CollidableVehicleBehavior;

import jall;
static import org_allbinary_game_layer_pickup_PickedUpLayerInterface;
static import org_allbinary_logic_communication_log_ForcedLogUtil;
static import org_allbinary_game_collision_CollidableInterfaceCompositeInterface;
static import org_allbinary_game_collision_CollisionType;
static import org_allbinary_game_collision_CollisionTypeFactory;
static import org_allbinary_game_layer_special_CollidableDestroyableDamageableBehavior;
static import org_allbinary_game_layer_special_CollidableDestroyableDamageableLayer;
static import org_allbinary_game_layer_VehiclePropertiesCompositeInterface;
static import org_allbinary_game_layer_CollidableCompositeLayer;
static import org_allbinary_game_layer_VehicleProperties;
static import org_allbinary_game_layer_VehicleFrictionProperties;

class CollidableVehicleBehavior : org_allbinary_game_layer_special_CollidableDestroyableDamageableBehavior.CollidableDestroyableDamageableBehavior
{
    alias PickedUpLayerInterface = org_allbinary_game_layer_pickup_PickedUpLayerInterface.PickedUpLayerInterface;
    alias ForcedLogUtil = org_allbinary_logic_communication_log_ForcedLogUtil.ForcedLogUtil;
    alias CollidableInterfaceCompositeInterface = org_allbinary_game_collision_CollidableInterfaceCompositeInterface.CollidableInterfaceCompositeInterface;
    alias CollisionType = org_allbinary_game_collision_CollisionType.CollisionType;
    alias CollisionTypeFactory = org_allbinary_game_collision_CollisionTypeFactory.CollisionTypeFactory;
    alias CollidableDestroyableDamageableBehavior = org_allbinary_game_layer_special_CollidableDestroyableDamageableBehavior.CollidableDestroyableDamageableBehavior;
    alias CollidableDestroyableDamageableLayer = org_allbinary_game_layer_special_CollidableDestroyableDamageableLayer.CollidableDestroyableDamageableLayer;
    alias VehiclePropertiesCompositeInterface = org_allbinary_game_layer_VehiclePropertiesCompositeInterface.VehiclePropertiesCompositeInterface;
    alias CollidableCompositeLayer = org_allbinary_game_layer_CollidableCompositeLayer.CollidableCompositeLayer;
    alias VehicleProperties = org_allbinary_game_layer_VehicleProperties.VehicleProperties;
    alias VehicleFrictionProperties = org_allbinary_game_layer_VehicleFrictionProperties.VehicleFrictionProperties;
    long totalImpactVelocity = 0L;
    private long halfImpactVelocityX;
    private long halfImpactVelocityY;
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
            CollidableDestroyableDamageableLayer collidableDestroyableDamageableLayer = (jcast!(CollidableDestroyableDamageableLayer)(ownerLayer));
            collidableDestroyableDamageableLayer.getPickupBehavior().doPickupLayer(jcast!(PickedUpLayerInterface)(collidableInterfaceCompositeInterface));
        } else if (collisionType is collisionTypeFactory.COLLISION) {
            super.collide(ownerLayer, collidableInterfaceCompositeInterface);
        } else {
            this.collideVehicle(ownerLayer, jcast!(VehiclePropertiesCompositeInterface)(collidableInterfaceCompositeInterface));
        }
    }
    

    override void collideInterface(CollidableCompositeLayer ownerLayer, CollidableInterfaceCompositeInterface collidableInterfaceCompositeInterface)
    {
        ForcedLogUtil.log("Don't Use Interface Version It Is Slower", this);
    }
    

    void collideVehicle(CollidableCompositeLayer ownerLayer, VehiclePropertiesCompositeInterface vehiclePropertiesCompositeInterface)
    {
        VehiclePropertiesCompositeInterface ownerVehicleLayerInterface = (jcast!(VehiclePropertiesCompositeInterface)(ownerLayer));
        VehicleProperties ownerVehicleProperties = ownerVehicleLayerInterface.getVehicleProperties();
        VehicleProperties vehicleProperties = vehiclePropertiesCompositeInterface.getVehicleProperties();
        long impactVelocityX = ownerVehicleProperties.getVelocityProperties().getVelocityXBasicDecimalP().getUnscaled() - vehicleProperties.getVelocityProperties().getVelocityXBasicDecimalP().getUnscaled();
        long impactVelocityY = ownerVehicleProperties.getVelocityProperties().getVelocityYBasicDecimalP().getUnscaled() - vehicleProperties.getVelocityProperties().getVelocityYBasicDecimalP().getUnscaled();
        if (impactVelocityX != 0L) {
            this.halfImpactVelocityX = (impactVelocityX >> 1);
            ownerVehicleProperties.getVelocityProperties().getVelocityXBasicDecimalP().addlong(this.halfImpactVelocityX);
            vehicleProperties.getVelocityProperties().getVelocityXBasicDecimalP().addlong(this.halfImpactVelocityX);
        } else {
        }
        if (impactVelocityY != 0L) {
            this.halfImpactVelocityY = (impactVelocityY >> 1);
            ownerVehicleProperties.getVelocityProperties().getVelocityYBasicDecimalP().addlong(this.halfImpactVelocityY);
            vehicleProperties.getVelocityProperties().getVelocityXBasicDecimalP().addlong(this.halfImpactVelocityY);
        } else {
        }
        this.collideFriction(ownerVehicleLayerInterface);
        this.collideFriction(vehiclePropertiesCompositeInterface);
        this.totalImpactVelocity = impactVelocityX + impactVelocityY;
    }
    

    private void collideFriction(VehiclePropertiesCompositeInterface vehiclePropertiesCompositeInterface)
    {
        VehicleFrictionProperties vehicleFrictionProperties = vehiclePropertiesCompositeInterface.getVehicleProperties().getVehicleFrictionProperties();
        vehiclePropertiesCompositeInterface.getVehicleProperties().getVehicleFrictionProperties().friction(vehiclePropertiesCompositeInterface.getVehicleProperties().getVelocityProperties(), vehicleFrictionProperties.getCrashFrictionNominator());
    }
}

