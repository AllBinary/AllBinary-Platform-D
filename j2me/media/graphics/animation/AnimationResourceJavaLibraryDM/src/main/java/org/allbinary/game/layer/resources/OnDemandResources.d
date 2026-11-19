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
module org_allbinary_game_layer_resources_OnDemandResources;

import jall;
static import org_allbinary_animation_resource_BaseResourceAnimationInterfaceFactoryInterfaceFactory;
static import org_allbinary_image_ImageCache;
static import org_allbinary_logic_communication_log_LogUtil;

class OnDemandResources : JObjectBase
{
    alias BaseResourceAnimationInterfaceFactoryInterfaceFactory = org_allbinary_animation_resource_BaseResourceAnimationInterfaceFactoryInterfaceFactory.BaseResourceAnimationInterfaceFactoryInterfaceFactory;
    alias ImageCache = org_allbinary_image_ImageCache.ImageCache;
    alias LogUtil = org_allbinary_logic_communication_log_LogUtil.LogUtil;
    LogUtil logUtil;
    private static __gshared OnDemandResources jcell_NULL_ON_DEMAND_RESOURCES;
    static ref OnDemandResources NULL_ON_DEMAND_RESOURCES() { jclinit(); return jcell_NULL_ON_DEMAND_RESOURCES; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_NULL_ON_DEMAND_RESOURCES = new OnDemandResources();
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_OnDemandResources()
{
    this.logUtil = LogUtil.getInstance();
}
    

    this()
    {
        this.jfields_OnDemandResources();
    }
    

    void waitFor()
    {
    }
    

    void init_()
    {
    }
    

    int initAt(ImageCache imageCache, BaseResourceAnimationInterfaceFactoryInterfaceFactory resourceAnimationInterfaceFactoryInterfaceFactory, int portion, string loadingString, int index)
    {
        return 0;
    }
}

