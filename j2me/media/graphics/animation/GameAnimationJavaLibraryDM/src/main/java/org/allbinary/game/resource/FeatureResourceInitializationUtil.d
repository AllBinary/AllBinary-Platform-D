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
module org_allbinary_game_resource_FeatureResourceInitializationUtil;

import jall;
static import org_allbinary_animation_FeaturedAnimationInterfaceFactoryInterfaceFactory;
static import org_allbinary_logic_communication_log_LogUtil;
static import org_allbinary_string_CommonStrings;
static import org_allbinary_game_resource_FeaturedResourceFactory;
static import org_allbinary_game_resource_FeaturedResourceRelativeRelationshipFactory;

class FeatureResourceInitializationUtil : JObjectBase
{
    alias FeaturedAnimationInterfaceFactoryInterfaceFactory = org_allbinary_animation_FeaturedAnimationInterfaceFactoryInterfaceFactory.FeaturedAnimationInterfaceFactoryInterfaceFactory;
    alias LogUtil = org_allbinary_logic_communication_log_LogUtil.LogUtil;
    alias CommonStrings = org_allbinary_string_CommonStrings.CommonStrings;
    alias FeaturedResourceFactory = org_allbinary_game_resource_FeaturedResourceFactory.FeaturedResourceFactory;
    alias FeaturedResourceRelativeRelationshipFactory = org_allbinary_game_resource_FeaturedResourceRelativeRelationshipFactory.FeaturedResourceRelativeRelationshipFactory;
    LogUtil logUtil;
    private static __gshared FeatureResourceInitializationUtil jcell_instance;
    private static ref FeatureResourceInitializationUtil instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new FeatureResourceInitializationUtil();
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_FeatureResourceInitializationUtil()
{
    this.logUtil = LogUtil.getInstance();
}

this()
{
    this.jfields_FeatureResourceInitializationUtil();
}
    

    static FeatureResourceInitializationUtil getInstance()
    {
        return FeatureResourceInitializationUtil.instance;
    }
    

    void init_(int level)
    {
        CommonStrings commonStrings = CommonStrings.getInstance();
        this.logUtil.putF(commonStrings.START, this, commonStrings.INIT);
        FeaturedResourceFactory featuredResourceFactory = FeaturedAnimationInterfaceFactoryInterfaceFactory.getInstance();
        featuredResourceFactory.init_(level);
        FeaturedResourceRelativeRelationshipFactory.getInstance().init_(level);
    }
}

