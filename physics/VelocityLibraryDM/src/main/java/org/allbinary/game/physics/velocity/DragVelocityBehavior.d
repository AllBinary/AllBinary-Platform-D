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
module org_allbinary_game_physics_velocity_DragVelocityBehavior;

import jall;
static import org_allbinary_logic_math_BasicDecimal;
static import org_allbinary_game_physics_velocity_VelocityBehaviorBase;
static import org_allbinary_game_physics_velocity_BasicVelocityProperties;

class DragVelocityBehavior : org_allbinary_game_physics_velocity_VelocityBehaviorBase.VelocityBehaviorBase
{
    alias BasicDecimal = org_allbinary_logic_math_BasicDecimal.BasicDecimal;
    alias VelocityBehaviorBase = org_allbinary_game_physics_velocity_VelocityBehaviorBase.VelocityBehaviorBase;
    alias BasicVelocityProperties = org_allbinary_game_physics_velocity_BasicVelocityProperties.BasicVelocityProperties;
    private static __gshared DragVelocityBehavior jcell_instance;
    static ref DragVelocityBehavior instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new DragVelocityBehavior();
}
    static if (__traits(hasMember, org_allbinary_game_physics_velocity_VelocityBehaviorBase.VelocityBehaviorBase, "reduce") && __traits(getOverloads, org_allbinary_game_physics_velocity_VelocityBehaviorBase.VelocityBehaviorBase, "reduce").length > 0) alias reduce = org_allbinary_game_physics_velocity_VelocityBehaviorBase.VelocityBehaviorBase.reduce;
    static if (__traits(hasMember, org_allbinary_game_physics_velocity_VelocityBehaviorBase.VelocityBehaviorBase, "reduceX") && __traits(getOverloads, org_allbinary_game_physics_velocity_VelocityBehaviorBase.VelocityBehaviorBase, "reduceX").length > 0) alias reduceX = org_allbinary_game_physics_velocity_VelocityBehaviorBase.VelocityBehaviorBase.reduceX;
    static if (__traits(hasMember, org_allbinary_game_physics_velocity_VelocityBehaviorBase.VelocityBehaviorBase, "reduceY") && __traits(getOverloads, org_allbinary_game_physics_velocity_VelocityBehaviorBase.VelocityBehaviorBase, "reduceY").length > 0) alias reduceY = org_allbinary_game_physics_velocity_VelocityBehaviorBase.VelocityBehaviorBase.reduceY;
    

    override void reduce(BasicVelocityProperties velocityProperties, int nominator, int denominator)
    {
        if (velocityProperties.getVelocityXBasicDecimalP().getUnscaled() != 0L) {
            BasicDecimal basicDecimal = velocityProperties.getVelocityXBasicDecimalP();
            basicDecimal.multiplyint(nominator);
            basicDecimal.divideint(denominator);
        }
        if (velocityProperties.getVelocityYBasicDecimalP().getUnscaled() != 0L) {
            BasicDecimal basicDecimal = velocityProperties.getVelocityYBasicDecimalP();
            basicDecimal.multiplyint(nominator);
            basicDecimal.divideint(denominator);
        }
    }
    

    override void reduceX(BasicVelocityProperties velocityProperties, int nominator, int denominator)
    {
        BasicDecimal basicDecimal = velocityProperties.getVelocityXBasicDecimalP();
        if (basicDecimal.getUnscaled() != 0L) {
            basicDecimal.multiplyint(nominator);
            basicDecimal.divideint(denominator);
        }
    }
    

    override void reduceY(BasicVelocityProperties velocityProperties, int nominator, int denominator)
    {
        if (velocityProperties.getVelocityYBasicDecimalP().getUnscaled() != 0L) {
            BasicDecimal basicDecimal = velocityProperties.getVelocityYBasicDecimalP();
            basicDecimal.multiplyint(nominator);
            basicDecimal.divideint(denominator);
        }
    }
}

