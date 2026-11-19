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
module org_allbinary_physics_movement_NoMovementFactory;

import jall;
static import org_allbinary_physics_movement_Movement;

class NoMovementFactory : JObjectBase
{
    alias Movement = org_allbinary_physics_movement_Movement.Movement;
    private Movement movement;
    private static __gshared NoMovementFactory jcell_instance;
    private static ref NoMovementFactory instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new NoMovementFactory();
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_NoMovementFactory()
{
    this.movement = new Movement();
}

this()
{
    this.jfields_NoMovementFactory();
}
    

    static NoMovementFactory getInstance()
    {
        return NoMovementFactory.instance;
    }
    

    final Movement getMovmentInstance()
    {
        return this.movement;
    }
}

