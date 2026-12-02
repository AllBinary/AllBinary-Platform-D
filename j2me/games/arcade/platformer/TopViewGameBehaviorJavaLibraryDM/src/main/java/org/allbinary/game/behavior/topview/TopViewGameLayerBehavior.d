/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2022 AllBinary 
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
module org_allbinary_game_behavior_topview_TopViewGameLayerBehavior;

import jall;
static import org_allbinary_game_layer_behavior_GameLayerBehavior;
static import org_allbinary_game_physics_acceleration_BasicAccelerationProperties;
static import org_allbinary_game_physics_velocity_VelocityProperties;
static import org_allbinary_game_behavior_topview_InitialJumpBehavior;

class TopViewGameLayerBehavior : org_allbinary_game_layer_behavior_GameLayerBehavior.GameLayerBehavior
{
    alias GameLayerBehavior = org_allbinary_game_layer_behavior_GameLayerBehavior.GameLayerBehavior;
    alias BasicAccelerationProperties = org_allbinary_game_physics_acceleration_BasicAccelerationProperties.BasicAccelerationProperties;
    alias VelocityProperties = org_allbinary_game_physics_velocity_VelocityProperties.VelocityProperties;
    alias InitialJumpBehavior = org_allbinary_game_behavior_topview_InitialJumpBehavior.InitialJumpBehavior;
    int maxGravityActionIndex;
    bool isJumpAction = true;
    bool isJumpOver = false;
    bool isFallingWithoutJumpAttempt = false;
    int gravityActionIndex = 0;
    

    this(int maxGravityActionIndex)
    {
        this.maxGravityActionIndex = maxGravityActionIndex;
    }
    

    void gravity()
    {
        if (this.gravityActionIndex == 0) {
            this.gravityActionIndex++;
            this.isFallingWithoutJumpAttempt = true;
        }
    }
    

    void land(VelocityProperties velocityProperties)
    {
        velocityProperties.getVelocityYBasicDecimalP().setint(0);
        this.landReset();
    }
    

    void landReset()
    {
        this.gravityActionIndex = 0;
        this.isFallingWithoutJumpAttempt = false;
        this.isJumpAction = true;
        this.isJumpOver = false;
    }
    

    void up(VelocityProperties velocityProperties, BasicAccelerationProperties acceleration, InitialJumpBehavior jumpBehavior, int accelerationMultiplier)
    {
        if (!this.isJumpOver) {
            if (this.gravityActionIndex < this.maxGravityActionIndex) {
                int acceleration2 = -acceleration.getForward() * accelerationMultiplier;
                velocityProperties.getVelocityYBasicDecimalP().addint(acceleration2);
                velocityProperties.limitXYToForwardAndReverseMaxVelocity();
                this.gravityActionIndex++;
            } else {
            }
        } else {
        }
        if (this.isJumpAction) {
            jumpBehavior.process();
            this.isJumpAction = false;
        }
    }
    

    void inputFrames(VelocityProperties velocityProperties)
    {
        if (this.gravityActionIndex > 0 && velocityProperties.getVelocityYBasicDecimalP().getUnscaled() > 0L) {
            this.isJumpOver = true;
        }
    }
}

