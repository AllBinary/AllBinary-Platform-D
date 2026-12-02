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
module org_allbinary_game_layer_resources_OnDemandLoader;

import jall;
static import org_allbinary_animation_resource_BaseResourceAnimationInterfaceFactoryInterfaceFactory;
static import org_allbinary_game_configuration_feature_Features;
static import org_allbinary_game_configuration_feature_MainFeatureFactory;
static import org_allbinary_game_layer_GameLayerPlacementInterfaceBasicArrayListFactoryInterfaceFactory;
static import org_allbinary_game_layer_LayerPlacementInterfaceBasicArrayListFactoryInterface;
static import org_allbinary_game_resource_ResourceLoadingLevelFactory;
static import org_allbinary_image_ImageCache;
static import org_allbinary_logic_communication_log_PreLogUtil;
static import org_allbinary_logic_string_StringMaker;
static import org_allbinary_string_CommonStrings;
static import org_allbinary_game_layer_resources_OnDemandResourcesFactory;
static import org_allbinary_game_layer_resources_OnDemandResources;

class OnDemandLoader : JObjectBase
{
    alias BaseResourceAnimationInterfaceFactoryInterfaceFactory = org_allbinary_animation_resource_BaseResourceAnimationInterfaceFactoryInterfaceFactory.BaseResourceAnimationInterfaceFactoryInterfaceFactory;
    alias Features = org_allbinary_game_configuration_feature_Features.Features;
    alias MainFeatureFactory = org_allbinary_game_configuration_feature_MainFeatureFactory.MainFeatureFactory;
    alias GameLayerPlacementInterfaceBasicArrayListFactoryInterfaceFactory = org_allbinary_game_layer_GameLayerPlacementInterfaceBasicArrayListFactoryInterfaceFactory.GameLayerPlacementInterfaceBasicArrayListFactoryInterfaceFactory;
    alias LayerPlacementInterfaceBasicArrayListFactoryInterface = org_allbinary_game_layer_LayerPlacementInterfaceBasicArrayListFactoryInterface.LayerPlacementInterfaceBasicArrayListFactoryInterface;
    alias ResourceLoadingLevelFactory = org_allbinary_game_resource_ResourceLoadingLevelFactory.ResourceLoadingLevelFactory;
    alias ImageCache = org_allbinary_image_ImageCache.ImageCache;
    alias PreLogUtil = org_allbinary_logic_communication_log_PreLogUtil.PreLogUtil;
    alias StringMaker = org_allbinary_logic_string_StringMaker.StringMaker;
    alias CommonStrings = org_allbinary_string_CommonStrings.CommonStrings;
    alias OnDemandResourcesFactory = org_allbinary_game_layer_resources_OnDemandResourcesFactory.OnDemandResourcesFactory;
    alias OnDemandResources = org_allbinary_game_layer_resources_OnDemandResources.OnDemandResources;
    private OnDemandResourcesFactory onDemandResourcesFactory;
    private GameLayerPlacementInterfaceBasicArrayListFactoryInterfaceFactory gameLayerPlacementInterfaceBasicArrayListFactoryInterfaceFactory;
    private BaseResourceAnimationInterfaceFactoryInterfaceFactory resourceAnimationInterfaceFactoryInterfaceFactory;
    

    this(OnDemandResourcesFactory onDemandResourcesFactory, GameLayerPlacementInterfaceBasicArrayListFactoryInterfaceFactory gameLayerPlacementInterfaceBasicArrayListFactoryInterfaceFactory, BaseResourceAnimationInterfaceFactoryInterfaceFactory resourceAnimationInterfaceFactoryInterfaceFactory)
    {
        this.onDemandResourcesFactory = onDemandResourcesFactory;
        this.gameLayerPlacementInterfaceBasicArrayListFactoryInterfaceFactory = gameLayerPlacementInterfaceBasicArrayListFactoryInterfaceFactory;
        this.resourceAnimationInterfaceFactoryInterfaceFactory = resourceAnimationInterfaceFactoryInterfaceFactory;
    }
    

    void init_(ImageCache imageCache, int level, string loadingString)
    {
        ResourceLoadingLevelFactory resourceLoadingLevelFactory = ResourceLoadingLevelFactory.getInstance();
        if (Features.getInstance().isFeature(MainFeatureFactory.getInstance().LOAD_ALL)) {
            if (this.resourceAnimationInterfaceFactoryInterfaceFactory.isInitialized()) {
                return;
            }
            this.initAll(imageCache, loadingString);
        } else if (level != resourceLoadingLevelFactory.LOAD_ALL.getLevel()) {
            LayerPlacementInterfaceBasicArrayListFactoryInterface layerPlacementInterfaceBasicArrayListFactoryInterface = this.gameLayerPlacementInterfaceBasicArrayListFactoryInterfaceFactory.getInstance(level);
            this.initLevel(layerPlacementInterfaceBasicArrayListFactoryInterface, imageCache, level, loadingString);
        }
    }
    

    private void initAll(ImageCache imageCache, string loadingString)
    {
        int index = 0;
        int portion = 120;
        OnDemandResources onDemandResources;
        for (int onDemandIndex = this.onDemandResourcesFactory.size(); --onDemandIndex >= 0; ) {
            onDemandResources = jcast!(OnDemandResources)(this.onDemandResourcesFactory.remove(onDemandIndex));
            if (onDemandResources !is OnDemandResources.NULL_ON_DEMAND_RESOURCES) {
                index = onDemandResources.initAt(imageCache, this.resourceAnimationInterfaceFactoryInterfaceFactory, portion, loadingString, index);
            }
        }
    }
    

    private void initLevel(LayerPlacementInterfaceBasicArrayListFactoryInterface layerPlacementInterfaceBasicArrayListFactoryInterface, ImageCache imageCache, int level, string loadingString)
    {
        CommonStrings commonStrings = CommonStrings.getInstance();
        int portion = 120;
        int index = 0;
        int[] onDemandArray = layerPlacementInterfaceBasicArrayListFactoryInterface.getOnDemandResources();
        PreLogUtil.put(jstr(new StringMaker().append(commonStrings.START).appendint(cast(int) onDemandArray.length)), this, "initLevel");
        OnDemandResources onDemandResources;
        for (int onDemandIndex = cast(int) onDemandArray.length; --onDemandIndex >= 0; ) {
            onDemandResources = jcast!(OnDemandResources)(this.onDemandResourcesFactory.remove(onDemandArray[onDemandIndex]));
            if (onDemandResources !is OnDemandResources.NULL_ON_DEMAND_RESOURCES) {
                index = onDemandResources.initAt(imageCache, this.resourceAnimationInterfaceFactoryInterfaceFactory, portion, loadingString, index);
            }
        }
    }
}

