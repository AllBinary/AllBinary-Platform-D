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
module org_allbinary_game_configuration_feature_TouchFeatureFactory;

import jall;
static import org_allbinary_game_configuration_feature_TouchFeature;

class TouchFeatureFactory : JObjectBase
{
    alias TouchFeature = org_allbinary_game_configuration_feature_TouchFeature.TouchFeature;
    TouchFeature TOUCH_ENABLED;
    TouchFeature SHOW_SCREEN_BUTTONS;
    TouchFeature AUTO_HIDE_SHOW_SCREEN_BUTTONS;
    TouchFeature HIDE_SCREEN_BUTTONS;
    private static __gshared TouchFeatureFactory jcell_instance;
    private static ref TouchFeatureFactory instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new TouchFeatureFactory();
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_TouchFeatureFactory()
{
    this.TOUCH_ENABLED = new TouchFeature("Touch Enabled");
    this.SHOW_SCREEN_BUTTONS = new TouchFeature("Show");
    this.AUTO_HIDE_SHOW_SCREEN_BUTTONS = new TouchFeature("Auto Hide (One Level)");
    this.HIDE_SCREEN_BUTTONS = new TouchFeature("Hide");
}
    

    static TouchFeatureFactory getInstance()
    {
        return TouchFeatureFactory.instance;
    }
    

    this()
    {
        this.jfields_TouchFeatureFactory();
    }
}

