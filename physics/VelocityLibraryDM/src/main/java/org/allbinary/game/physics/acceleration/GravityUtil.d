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
module org_allbinary_game_physics_acceleration_GravityUtil;

import jall;
static import org_allbinary_game_physics_velocity_BasicVelocityProperties;

class GravityUtil : JObjectBase
{
    alias BasicVelocityProperties = org_allbinary_game_physics_velocity_BasicVelocityProperties.BasicVelocityProperties;
    int GAME_GRAVITY_VELOCITY = 1800;
    int MAX_GAME_VELOCITY = 18000;
    private static __gshared GravityUtil jcell_instance;
    private static ref GravityUtil instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new GravityUtil();
}
    

    static GravityUtil getInstance()
    {
        return GravityUtil.instance;
    }
    

    final void process(BasicVelocityProperties velocityProperties, int customGravity)
    {
        velocityProperties.getVelocityYBasicDecimalP().addint(customGravity);
    }
}

