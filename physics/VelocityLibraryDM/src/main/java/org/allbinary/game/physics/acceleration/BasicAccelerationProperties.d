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
module org_allbinary_game_physics_acceleration_BasicAccelerationProperties;

import jall;

class BasicAccelerationProperties : JObjectBase
{
    private int forward;
    private int reverse;
    

    this(int forward, int reverse)
    {
        this.setForward(forward);
        this.setReverse(reverse);
    }
    

    void setReverse(int reverse)
    {
        this.reverse = reverse;
    }
    

    int getReverse()
    {
        return this.reverse;
    }
    

    void setForward(int forward)
    {
        this.forward = forward;
    }
    

    int getForward()
    {
        return this.forward;
    }
}

