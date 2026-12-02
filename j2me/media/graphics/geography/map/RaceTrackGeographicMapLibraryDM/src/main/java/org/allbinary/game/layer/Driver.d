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
module org_allbinary_game_layer_Driver;

import jall;
static import org_allbinary_logic_math_SmallIntegerSingletonFactory;
static import org_allbinary_game_layer_Aggression;

class Driver : JObjectBase
{
    alias SmallIntegerSingletonFactory = org_allbinary_logic_math_SmallIntegerSingletonFactory.SmallIntegerSingletonFactory;
    alias Aggression = org_allbinary_game_layer_Aggression.Aggression;
    private Integer turnSpeed;
    private Integer trackPathSelectionSkill;
    private Aggression aggression;
    private static __gshared Driver jcell_NULL_DRIVER;
    static ref Driver NULL_DRIVER() { jclinit(); return jcell_NULL_DRIVER; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_NULL_DRIVER = new Driver(SmallIntegerSingletonFactory.getInstance().getAt(0), SmallIntegerSingletonFactory.getInstance().getAt(0), new Aggression(SmallIntegerSingletonFactory.getInstance().getAt(0), SmallIntegerSingletonFactory.getInstance().getAt(0), SmallIntegerSingletonFactory.getInstance().getAt(0)));
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_Driver()
{
    this.turnSpeed = SmallIntegerSingletonFactory.getInstance().getAt(0);
    this.trackPathSelectionSkill = SmallIntegerSingletonFactory.getInstance().getAt(0);
}
    

    this(Integer turnSpeed, Integer trackPathSelectionSkill, Aggression aggression)
    {
        this.jfields_Driver();
        this.setTurnSpeed(turnSpeed);
        this.setTrackPathSelectionSkill(trackPathSelectionSkill);
        this.aggression = aggression;
    }
    

    Integer getTurnSpeed()
    {
        return this.turnSpeed;
    }
    

    void setTurnSpeed(Integer turnSpeed)
    {
        this.turnSpeed = turnSpeed;
    }
    

    Integer getTrackPathSelectionSkill()
    {
        return this.trackPathSelectionSkill;
    }
    

    void setTrackPathSelectionSkill(Integer trackPathSelectionSkill)
    {
        this.trackPathSelectionSkill = trackPathSelectionSkill;
    }
    

    Aggression getAggression()
    {
        return this.aggression;
    }
    

    void setAggression(Aggression aggression)
    {
        this.aggression = aggression;
    }
}

