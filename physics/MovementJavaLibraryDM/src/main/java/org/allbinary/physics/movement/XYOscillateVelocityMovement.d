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
module org_allbinary_physics_movement_XYOscillateVelocityMovement;

import jall;
static import org_allbinary_game_layer_AllBinaryGameLayer;
static import org_allbinary_game_physics_velocity_VelocityProperties;
static import org_allbinary_logic_math_BasicDecimal;
static import org_allbinary_physics_movement_BasicConstantVelocityMovement;

class XYOscillateVelocityMovement : org_allbinary_physics_movement_BasicConstantVelocityMovement.BasicConstantVelocityMovement
{
    alias AllBinaryGameLayer = org_allbinary_game_layer_AllBinaryGameLayer.AllBinaryGameLayer;
    alias VelocityProperties = org_allbinary_game_physics_velocity_VelocityProperties.VelocityProperties;
    alias BasicDecimal = org_allbinary_logic_math_BasicDecimal.BasicDecimal;
    alias BasicConstantVelocityMovement = org_allbinary_physics_movement_BasicConstantVelocityMovement.BasicConstantVelocityMovement;
    private int oscillateMin;
    private int oscillateMax;
    private int oscillate;
    private bool oscillatePositive;
    static if (__traits(hasMember, org_allbinary_physics_movement_BasicConstantVelocityMovement.BasicConstantVelocityMovement, "process") && __traits(getOverloads, org_allbinary_physics_movement_BasicConstantVelocityMovement.BasicConstantVelocityMovement, "process").length > 0) alias process = org_allbinary_physics_movement_BasicConstantVelocityMovement.BasicConstantVelocityMovement.process;
    

    this(BasicDecimal speedBasicDecimal, int oscillateMin, int oscillateMax)
    {
        super(speedBasicDecimal, new VelocityProperties(cast(int) (speedBasicDecimal.getUnscaled()), cast(int) (speedBasicDecimal.getUnscaled())));
        this.oscillateMin = oscillateMin;
        this.oscillateMax = oscillateMax;
    }
    

    override void process(AllBinaryGameLayer layer)
    {
        super.process(layer);
        if (this.oscillate < this.oscillateMin) {
            this.oscillatePositive = true;
            this.getVelocityProperties().getVelocityYBasicDecimalP().addint(3000);
        } else if (this.oscillate > this.oscillateMax) {
            this.oscillatePositive = false;
            this.getVelocityProperties().getVelocityYBasicDecimalP().subtractint(3000);
        }
        if (this.oscillatePositive) {
            this.oscillate++;
            this.getVelocityProperties().getVelocityXBasicDecimalP().addint(5000);
        } else {
            this.oscillate--;
            this.getVelocityProperties().getVelocityXBasicDecimalP().subtractint(5000);
        }
    }
}

