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
module org_allbinary_android_input_motion_AnalogControllerHelper;

import jall;
static import org_allbinary_game_layer_special_CollidableDestroyableDamageableLayer;
static import org_allbinary_time_TimeDelayHelper;
static import org_allbinary_android_input_motion_AnalogControllerConfigurationFactory;

class AnalogControllerHelper : JObjectBase
{
    alias CollidableDestroyableDamageableLayer = org_allbinary_game_layer_special_CollidableDestroyableDamageableLayer.CollidableDestroyableDamageableLayer;
    alias TimeDelayHelper = org_allbinary_time_TimeDelayHelper.TimeDelayHelper;
    alias AnalogControllerConfigurationFactory = org_allbinary_android_input_motion_AnalogControllerConfigurationFactory.AnalogControllerConfigurationFactory;
    private int reduceTimeFactor;
    private int SCALE_VALUE;
    private TimeDelayHelper rightTimeElapsedHelper;
    private TimeDelayHelper leftTimeElapsedHelper;
    private TimeDelayHelper downTimeElapsedHelper;
    private TimeDelayHelper upTimeElapsedHelper;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_AnalogControllerHelper()
{
    this.SCALE_VALUE = AnalogControllerConfigurationFactory.getInstance().SCALE_VALUE;
    this.rightTimeElapsedHelper = new TimeDelayHelper(0);
    this.leftTimeElapsedHelper = new TimeDelayHelper(0);
    this.downTimeElapsedHelper = new TimeDelayHelper(0);
    this.upTimeElapsedHelper = new TimeDelayHelper(0);
}
    

    this(int reduceTimeFactor)
    {
        this.jfields_AnalogControllerHelper();
        this.reduceTimeFactor = reduceTimeFactor;
    }
    

    void right(CollidableDestroyableDamageableLayer collidableDestroyableDamageableLayer, int xAnalogValue)
    {
        this.rightTimeElapsedHelper.delay = ((this.SCALE_VALUE - xAnalogValue) >> this.reduceTimeFactor);
        if (this.rightTimeElapsedHelper.isTimeTNT()) {
            collidableDestroyableDamageableLayer.right();
        }
    }
    

    void left(CollidableDestroyableDamageableLayer collidableDestroyableDamageableLayer, int xAnalogValue)
    {
        this.leftTimeElapsedHelper.delay = ((this.SCALE_VALUE + xAnalogValue) >> this.reduceTimeFactor);
        if (this.leftTimeElapsedHelper.isTimeTNT()) {
            collidableDestroyableDamageableLayer.left();
        }
    }
    

    void up(CollidableDestroyableDamageableLayer collidableDestroyableDamageableLayer, int xAnalogValue)
    {
        this.upTimeElapsedHelper.delay = ((this.SCALE_VALUE - xAnalogValue) >> this.reduceTimeFactor);
        if (this.upTimeElapsedHelper.isTimeTNT()) {
            collidableDestroyableDamageableLayer.up();
        }
    }
    

    void down(CollidableDestroyableDamageableLayer collidableDestroyableDamageableLayer, int xAnalogValue)
    {
        this.downTimeElapsedHelper.delay = ((this.SCALE_VALUE + xAnalogValue) >> this.reduceTimeFactor);
        if (this.downTimeElapsedHelper.isTimeTNT()) {
            collidableDestroyableDamageableLayer.down();
        }
    }
}

