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
module org_allbinary_game_physics_velocity_VelocityInterface;

import jall;
static import org_allbinary_game_physics_velocity_BasicVelocityInterface;

interface VelocityInterface : JObject, org_allbinary_game_physics_velocity_BasicVelocityInterface.BasicVelocityInterface
{
    alias BasicVelocityInterface = org_allbinary_game_physics_velocity_BasicVelocityInterface.BasicVelocityInterface;
    int getMaxForwardVelocity();
    int getMaxReverseVelocity();
    void limitMaxXYForwardVelocity();
    void limitMaxXYReverseVelocity();
    void limitXYToForwardAndReverseMaxVelocity();
    void limitMaxXYVelocity(int maxVelocity);
    void setMaxForwardVelocity(int maxForwardVelocity);
    void setMaxReverseVelocity(int maxReverseVelocity);
}

