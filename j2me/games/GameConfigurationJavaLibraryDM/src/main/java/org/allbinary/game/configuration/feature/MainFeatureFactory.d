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
module org_allbinary_game_configuration_feature_MainFeatureFactory;

import jall;
static import org_allbinary_game_configuration_feature_Feature;

class MainFeatureFactory : JObjectBase
{
    alias Feature = org_allbinary_game_configuration_feature_Feature.Feature;
    Feature FULL_SCREEN;
    Feature TITLE_BAR;
    Feature STATIC;
    Feature LOAD_ONDEMAND;
    Feature LOAD_ALL;
    private static __gshared MainFeatureFactory jcell_instance;
    private static ref MainFeatureFactory instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new MainFeatureFactory();
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_MainFeatureFactory()
{
    this.FULL_SCREEN = new Feature("Full Screen");
    this.TITLE_BAR = new Feature("Title Bar");
    this.STATIC = new Feature("Static Dependent Feature");
    this.LOAD_ONDEMAND = new Feature("Load OnDemand");
    this.LOAD_ALL = new Feature("Load All");
}

this()
{
    this.jfields_MainFeatureFactory();
}
    

    static MainFeatureFactory getInstance()
    {
        return MainFeatureFactory.instance;
    }
}

