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
module org_allbinary_game_configuration_feature_InputFeatureFactory;

import jall;
static import org_allbinary_game_configuration_feature_InputFeature;
static import org_allbinary_game_configuration_feature_Features;

class InputFeatureFactory : JObjectBase
{
    alias InputFeature = org_allbinary_game_configuration_feature_InputFeature.InputFeature;
    alias Features = org_allbinary_game_configuration_feature_Features.Features;
    InputFeature REMOVE_DUPLICATE_KEY_PRESSES;
    InputFeature INPUT_MAPPING;
    InputFeature MULTI_KEY_PRESS;
    InputFeature SINGLE_KEY_REPEAT_PRESS;
    InputFeature SINGLE_KEY_PRESS;
    private static __gshared InputFeatureFactory jcell_instance;
    private static ref InputFeatureFactory instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new InputFeatureFactory();
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_InputFeatureFactory()
{
    this.REMOVE_DUPLICATE_KEY_PRESSES = new InputFeature("Remove Duplicate Key Presses");
    this.INPUT_MAPPING = new InputFeature("Input Mapping");
    this.MULTI_KEY_PRESS = new InputFeature("Multi Key Press");
    this.SINGLE_KEY_REPEAT_PRESS = new InputFeature("Single Key Repeat Press");
    this.SINGLE_KEY_PRESS = new InputFeature("Single Key Press");
}
    

    static InputFeatureFactory getInstance()
    {
        return InputFeatureFactory.instance;
    }
    

    this()
    {
        this.jfields_InputFeatureFactory();
    }
    

    bool isSingleKeyProcessing()
    {
        Features features = Features.getInstance();
        if (features.isFeature(this.SINGLE_KEY_REPEAT_PRESS) || features.isFeature(this.SINGLE_KEY_PRESS)) {
            return true;
        } else {
            return false;
        }
        return false;
    }
}

