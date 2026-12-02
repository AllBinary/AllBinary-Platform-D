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
module org_allbinary_game_physics_velocity_VelocityProperties;

import jall;
static import org_allbinary_game_physics_velocity_BasicVelocityProperties;
static import org_allbinary_game_physics_velocity_VelocityInterface;

class VelocityProperties : org_allbinary_game_physics_velocity_BasicVelocityProperties.BasicVelocityProperties, org_allbinary_game_physics_velocity_VelocityInterface.VelocityInterface
{
    alias BasicVelocityProperties = org_allbinary_game_physics_velocity_BasicVelocityProperties.BasicVelocityProperties;
    alias VelocityInterface = org_allbinary_game_physics_velocity_VelocityInterface.VelocityInterface;
    private int maxForwardVelocity;
    private int maxReverseVelocity;
    private static __gshared VelocityProperties jcell_NULL_VELOCITY_PROPERTIES;
    static ref VelocityProperties NULL_VELOCITY_PROPERTIES() { jclinit(); return jcell_NULL_VELOCITY_PROPERTIES; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_NULL_VELOCITY_PROPERTIES = new VelocityProperties(0, 0);
}
    static if (__traits(hasMember, org_allbinary_game_physics_velocity_BasicVelocityProperties.BasicVelocityProperties, "setVelocityi") && __traits(getOverloads, org_allbinary_game_physics_velocity_BasicVelocityProperties.BasicVelocityProperties, "setVelocityi").length > 0) alias setVelocityi = org_allbinary_game_physics_velocity_BasicVelocityProperties.BasicVelocityProperties.setVelocityi;
    static if (__traits(hasMember, org_allbinary_game_physics_velocity_BasicVelocityProperties.BasicVelocityProperties, "addVelocityi") && __traits(getOverloads, org_allbinary_game_physics_velocity_BasicVelocityProperties.BasicVelocityProperties, "addVelocityi").length > 0) alias addVelocityi = org_allbinary_game_physics_velocity_BasicVelocityProperties.BasicVelocityProperties.addVelocityi;
    

    this(int maxForwardVelocity, int maxReverseVelocity)
    {
        this.setMaxForwardVelocity(maxForwardVelocity);
        this.setMaxReverseVelocity(maxReverseVelocity);
    }
    

    int getMaxForwardVelocity()
    {
        return this.maxForwardVelocity;
    }
    

    void setMaxForwardVelocity(int maxForwardVelocity)
    {
        this.maxForwardVelocity = maxForwardVelocity;
    }
    

    int getMaxReverseVelocity()
    {
        return this.maxReverseVelocity;
    }
    

    void setMaxReverseVelocity(int maxReverseVelocity)
    {
        this.maxReverseVelocity = maxReverseVelocity;
    }
    

    void limitMaxXYForwardVelocity()
    {
        this.limitMaxXYVelocity(this.getMaxForwardVelocity());
    }
    

    void limitMaxXYReverseVelocity()
    {
        this.limitMaxXYVelocity(this.getMaxReverseVelocity());
    }
    

    void limitMaxYForwardVelocity()
    {
        this.limitMaxYVelocity(this.getMaxForwardVelocity());
    }
    

    void limitMaxYReverseVelocity()
    {
        this.limitMaxYVelocity(this.getMaxReverseVelocity());
    }
    

    void limitMaxXForwardVelocity()
    {
        this.limitMaxXVelocity(this.getMaxForwardVelocity());
    }
    

    void limitMaxXReverseVelocity()
    {
        this.limitMaxXVelocity(this.getMaxReverseVelocity());
    }
    

    bool isOverXYMaxForwardVelocity()
    {
        return this.isOverXYMaxVelocity(this.getMaxForwardVelocity());
    }
    

    bool isOverXYMaxReverseVelocity()
    {
        return this.isOverXYMaxVelocity(this.getMaxReverseVelocity());
    }
    

    void limitXYToForwardAndReverseMaxVelocity()
    {
        this.limitMaxXYForwardVelocity();
        this.limitMaxXYReverseVelocity();
    }
    

    void limitMaxXYVelocity(int maxVelocity)
    {
        this.limitMaxXVelocity(maxVelocity);
        this.limitMaxYVelocity(maxVelocity);
    }
    

    void limitMaxPositiveYVelocity(int maxVelocity)
    {
        if (this.velocityYBasicDecimal.getUnscaled() > cast(long) (maxVelocity)) {
            this.velocityYBasicDecimal.setint(maxVelocity);
        }
    }
    

    void limitMaxNegativeYVelocity(int maxVelocity)
    {
        if (this.velocityYBasicDecimal.getUnscaled() < cast(long) (-maxVelocity)) {
            this.velocityYBasicDecimal.setint(-maxVelocity);
        }
    }
    

    void limitMaxYVelocity(int maxVelocity)
    {
        this.limitMaxPositiveYVelocity(maxVelocity);
        this.limitMaxNegativeYVelocity(maxVelocity);
    }
    

    void limitMaxXVelocity(int maxVelocity)
    {
        if (this.velocityXBasicDecimal.getUnscaled() > cast(long) (maxVelocity)) {
            this.velocityXBasicDecimal.setint(maxVelocity);
        }
        if (this.velocityXBasicDecimal.getUnscaled() < cast(long) (-maxVelocity)) {
            this.velocityXBasicDecimal.setint(-maxVelocity);
        }
    }
    

    bool isOverXYMaxVelocity(int maxVelocity)
    {
        if (this.velocityXBasicDecimal.getUnscaled() > cast(long) (maxVelocity)) {
            return true;
        }
        if (this.velocityXBasicDecimal.getUnscaled() < cast(long) (-maxVelocity)) {
            return true;
        }
        if (this.velocityYBasicDecimal.getUnscaled() > cast(long) (maxVelocity)) {
            return true;
        }
        if (this.velocityYBasicDecimal.getUnscaled() < cast(long) (-maxVelocity)) {
            return true;
        }
        return false;
    }
    

    override void setVelocityi(long magnitude, int angle, int otherAngle)
    {
        super.setVelocityi(magnitude, angle, otherAngle);
        this.limitXYToForwardAndReverseMaxVelocity();
    }
    

    override void addVelocityi(long magnitude, int angle, int otherAngle)
    {
        super.addVelocityi(magnitude, angle, otherAngle);
        this.limitXYToForwardAndReverseMaxVelocity();
    }
}

