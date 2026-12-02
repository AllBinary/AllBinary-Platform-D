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
module org_allbinary_game_layer_VehicleProperties;

import jall;
static import org_allbinary_game_physics_velocity_VelocityProperties;
static import org_allbinary_game_layer_VehicleFrictionProperties;

class VehicleProperties : JObjectBase
{
    alias VelocityProperties = org_allbinary_game_physics_velocity_VelocityProperties.VelocityProperties;
    alias VehicleFrictionProperties = org_allbinary_game_layer_VehicleFrictionProperties.VehicleFrictionProperties;
    private VelocityProperties velocityProperties;
    private VehicleFrictionProperties vehicleFrictionProperties;
    

    this(VelocityProperties velocityProperties, VehicleFrictionProperties vehicleFrictionProperties)
    {
        this.velocityProperties = velocityProperties;
        this.vehicleFrictionProperties = vehicleFrictionProperties;
    }
    

    VehicleFrictionProperties getVehicleFrictionProperties()
    {
        return this.vehicleFrictionProperties;
    }
    

    void setVehicleFrictionProperties(VehicleFrictionProperties vehicleFrictionProperties)
    {
        this.vehicleFrictionProperties = vehicleFrictionProperties;
    }
    

    VelocityProperties getVelocityProperties()
    {
        return this.velocityProperties;
    }
}

