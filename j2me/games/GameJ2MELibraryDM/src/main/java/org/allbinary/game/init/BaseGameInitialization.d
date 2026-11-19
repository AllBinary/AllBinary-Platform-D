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
module org_allbinary_game_init_BaseGameInitialization;

import jall;
static import javax_microedition_lcdui_CommandListener;
static import org_allbinary_animation_FeaturedAnimationInterfaceFactoryInterfaceFactory;
static import org_allbinary_game_configuration_GameConfigurationCentral;
static import org_allbinary_game_configuration_event_ChangedGameFeatureListener;
static import org_allbinary_game_configuration_feature_InputFeatureFactory;
static import org_allbinary_game_configuration_feature_MainFeatureFactory;
static import org_allbinary_game_input_PlatformInputMappingFactory;
static import org_allbinary_game_input_event_GameKeyEventFactory;
static import org_allbinary_game_resource_FeaturedResourceRelativeRelationshipFactory;
static import org_allbinary_game_resource_ResourceInitialization;
static import org_allbinary_game_resource_ResourceLoadingLevelFactory;
static import org_allbinary_graphics_canvas_transition_progress_ProgressCanvas;
static import org_allbinary_graphics_canvas_transition_progress_ProgressCanvasFactory;
static import org_allbinary_image_GameFeatureImageCacheFactory;
static import org_allbinary_input_motion_CompleteMotionGestureInputToGameMotionGestureInput;
static import org_allbinary_input_motion_button_BasicTouchInputFactory;
static import org_allbinary_input_motion_button_CancelTouchButtonInputFactory;
static import org_allbinary_logic_system_security_licensing_AbeClientInformationInterface;
static import org_allbinary_game_init_GameInitializationInterface;

class BaseGameInitialization : JObjectBase, org_allbinary_game_init_GameInitializationInterface.GameInitializationInterface
{
    alias CommandListener = javax_microedition_lcdui_CommandListener.CommandListener;
    alias FeaturedAnimationInterfaceFactoryInterfaceFactory = org_allbinary_animation_FeaturedAnimationInterfaceFactoryInterfaceFactory.FeaturedAnimationInterfaceFactoryInterfaceFactory;
    alias GameConfigurationCentral = org_allbinary_game_configuration_GameConfigurationCentral.GameConfigurationCentral;
    alias ChangedGameFeatureListener = org_allbinary_game_configuration_event_ChangedGameFeatureListener.ChangedGameFeatureListener;
    alias InputFeatureFactory = org_allbinary_game_configuration_feature_InputFeatureFactory.InputFeatureFactory;
    alias MainFeatureFactory = org_allbinary_game_configuration_feature_MainFeatureFactory.MainFeatureFactory;
    alias PlatformInputMappingFactory = org_allbinary_game_input_PlatformInputMappingFactory.PlatformInputMappingFactory;
    alias GameKeyEventFactory = org_allbinary_game_input_event_GameKeyEventFactory.GameKeyEventFactory;
    alias FeaturedResourceRelativeRelationshipFactory = org_allbinary_game_resource_FeaturedResourceRelativeRelationshipFactory.FeaturedResourceRelativeRelationshipFactory;
    alias ResourceInitialization = org_allbinary_game_resource_ResourceInitialization.ResourceInitialization;
    alias ResourceLoadingLevelFactory = org_allbinary_game_resource_ResourceLoadingLevelFactory.ResourceLoadingLevelFactory;
    alias ProgressCanvas = org_allbinary_graphics_canvas_transition_progress_ProgressCanvas.ProgressCanvas;
    alias ProgressCanvasFactory = org_allbinary_graphics_canvas_transition_progress_ProgressCanvasFactory.ProgressCanvasFactory;
    alias GameFeatureImageCacheFactory = org_allbinary_image_GameFeatureImageCacheFactory.GameFeatureImageCacheFactory;
    alias CompleteMotionGestureInputToGameMotionGestureInput = org_allbinary_input_motion_CompleteMotionGestureInputToGameMotionGestureInput.CompleteMotionGestureInputToGameMotionGestureInput;
    alias BasicTouchInputFactory = org_allbinary_input_motion_button_BasicTouchInputFactory.BasicTouchInputFactory;
    alias CancelTouchButtonInputFactory = org_allbinary_input_motion_button_CancelTouchButtonInputFactory.CancelTouchButtonInputFactory;
    alias AbeClientInformationInterface = org_allbinary_logic_system_security_licensing_AbeClientInformationInterface.AbeClientInformationInterface;
    alias GameInitializationInterface = org_allbinary_game_init_GameInitializationInterface.GameInitializationInterface;
    ResourceInitialization[] resourceInitializationArray;
    private int portion;
    private bool initialized;
    int EARLY_RESOURCES = 0;
    int GAME_RESOURCES = 1;
    int EARLY_CHANGABLE_RESOURCES = 2;
    int GAME_CHANGABLE_RESOURCES = 3;
    private bool gameInitialized;
    private bool allLoaded;
    private static __gshared BaseGameInitialization jcell_NULL_BASE_GAME_INITIALIZATION;
    static ref BaseGameInitialization NULL_BASE_GAME_INITIALIZATION() { jclinit(); return jcell_NULL_BASE_GAME_INITIALIZATION; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_NULL_BASE_GAME_INITIALIZATION = new BaseGameInitialization(new ResourceInitialization[](0), 0);
}
    

    this(ResourceInitialization[] resourceInitializationArray, int portion)
    {
        this.resourceInitializationArray = resourceInitializationArray;
        this.portion = portion;
    }
    

    void initKey(int portion)
    {
    }
    

    void initKeyMapping(AbeClientInformationInterface abeClientInformation, int portion)
    {
        if (ChangedGameFeatureListener.getInstance().isChangedFeature(InputFeatureFactory.getInstance().INPUT_MAPPING)) {
            PlatformInputMappingFactory.getInstance().getPersistentInputMappingInstance().init_(abeClientInformation);
            ProgressCanvasFactory.getInstance().addNormalPortion(50, "Game Keys");
            ChangedGameFeatureListener.getInstance().remove(InputFeatureFactory.getInstance().INPUT_MAPPING);
        }
    }
    

    void init_(AbeClientInformationInterface abeClientInformation, CommandListener commandListener, int level)
    {
        ResourceLoadingLevelFactory resourceLoadingLevelFactory = ResourceLoadingLevelFactory.getInstance();
        if (!this.isInitialized() && (level == resourceLoadingLevelFactory.LOAD_ALL.getLevel() || level == resourceLoadingLevelFactory.LOAD_EARLY.getLevel())) {
            int localPortion = 40;
            if (level == resourceLoadingLevelFactory.LOAD_EARLY.getLevel()) {
                localPortion = 8;
            }
            this.setInitialized(true);
            this.initKey(this.getPortion());
            this.initKeyMapping(abeClientInformation, this.getPortion());
            GameKeyEventFactory.getInstance().init_();
            ProgressCanvas progressCanvas = ProgressCanvasFactory.getInstance();
            progressCanvas.addNormalPortion(localPortion, "Game Key Events");
            BasicTouchInputFactory.getInstance().init_(PlatformInputMappingFactory.getInstance().getPersistentInputMappingInstance().getInputMapping());
            CancelTouchButtonInputFactory.getInstance();
            progressCanvas.addNormalPortion(localPortion, "Touch Input");
            CompleteMotionGestureInputToGameMotionGestureInput.getInstance().init_();
            progressCanvas.addNormalPortion(localPortion, "Motion Input");
            GameFeatureImageCacheFactory.init_();
            progressCanvas.addNormalPortion(localPortion, "Image Cache");
            this.resourceInitializationArray[this.EARLY_RESOURCES].init_();
        }
    }
    

    void resourceInitialization(int level)
    {
        ResourceLoadingLevelFactory resourceLoadingLevelFactory = ResourceLoadingLevelFactory.getInstance();
        if (this.resourceAnimationChange() && level == resourceLoadingLevelFactory.LOAD_EARLY.getLevel()) {
            this.clearResources();
            this.resourceInitializationArray[this.EARLY_CHANGABLE_RESOURCES].init_();
        }
        if (this.resourceAnimationChange() && level == resourceLoadingLevelFactory.LOAD_ALL.getLevel()) {
            if (this.allLoaded) {
                this.clearResources();
            }
            if (FeaturedAnimationInterfaceFactoryInterfaceFactory.getInstance().getList().size() == 0) {
                this.resourceInitializationArray[this.EARLY_CHANGABLE_RESOURCES].init_();
            }
            this.resourceInitializationArray[this.GAME_CHANGABLE_RESOURCES].init_();
            this.allLoaded = true;
        }
    }
    

    bool resourceAnimationChange()
    {
        ChangedGameFeatureListener changedGameFeatureListener = ChangedGameFeatureListener.getInstance();
        GameConfigurationCentral gameConfigurationCentral = GameConfigurationCentral.getInstance();
        if (changedGameFeatureListener.isChangedGameConfiguration(gameConfigurationCentral.SCALE)) {
            return true;
        }
        if (ChangedGameFeatureListener.getInstance().isChangedFeature(MainFeatureFactory.getInstance().STATIC)) {
            return true;
        }
        return false;
    }
    

    private void clearResources()
    {
        this.allLoaded = false;
        GameFeatureImageCacheFactory.releaseAll();
        FeaturedAnimationInterfaceFactoryInterfaceFactory featuredAnimationInterfaceFactoryInterfaceFactory = FeaturedAnimationInterfaceFactoryInterfaceFactory.getInstance();
        featuredAnimationInterfaceFactoryInterfaceFactory.clear();
        FeaturedResourceRelativeRelationshipFactory.getInstance().clear();
    }
    

    void setGameInitialized(bool gameInitialized)
    {
        this.gameInitialized = gameInitialized;
    }
    

    bool isGameInitialized()
    {
        return this.gameInitialized;
    }
    

    int getPortion()
    {
        return this.portion;
    }
    

    void setInitialized(bool initialized)
    {
        this.initialized = initialized;
    }
    

    bool isInitialized()
    {
        return this.initialized;
    }
}

