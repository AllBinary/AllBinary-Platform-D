/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2006 AllBinary 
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
module org_allbinary_game_layer_SensorActionFactory;

import jall;
static import org_allbinary_game_layer_SensorAction;

class SensorActionFactory : JObjectBase
{
    alias SensorAction = org_allbinary_game_layer_SensorAction.SensorAction;
    SensorAction ATTACK;
    SensorAction EVADE;
    private static __gshared SensorActionFactory jcell_instance;
    private static ref SensorActionFactory instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new SensorActionFactory();
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_SensorActionFactory()
{
    this.ATTACK = new SensorAction("Attack");
    this.EVADE = new SensorAction("Evade");
}
    

    static SensorActionFactory getInstance()
    {
        return SensorActionFactory.instance;
    }
    

    this()
    {
        this.jfields_SensorActionFactory();
    }
}

