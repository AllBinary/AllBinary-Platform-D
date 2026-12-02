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
module org_allbinary_input_motion_button_TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory;

import jall;
static import javax_microedition_lcdui_Image;
static import org_allbinary_animation_AnimationBehaviorFactory;
static import org_allbinary_animation_NullAnimationFactory;
static import org_allbinary_animation_image_sprite_OneRowSpriteIndexedAnimationFactory;
static import org_allbinary_animation_resource_BaseResourceAnimationInterfaceFactoryInterfaceFactory;
static import org_allbinary_game_configuration_feature_Features;
static import org_allbinary_game_resource_ResourceLoadingLevelFactory;
static import org_allbinary_graphics_canvas_transition_progress_ProgressCanvas;
static import org_allbinary_graphics_canvas_transition_progress_ProgressCanvasFactory;
static import org_allbinary_graphics_opengles_OpenGLFeatureFactory;
static import org_allbinary_image_ImageCache;
static import org_allbinary_image_ImageCacheFactory;
static import org_allbinary_logic_StdUtil;
static import org_allbinary_logic_string_StringMaker;
static import org_allbinary_logic_system_os_OperatingSystemFactory;
static import org_allbinary_media_image_ImageCompleteUtil;
static import org_allbinary_input_motion_button_TouchButtonBlankResource;
static import org_allbinary_input_motion_button_TouchButtonResource;
static import org_allbinary_input_motion_button_TouchButtonGenericActionResource;
static import org_allbinary_input_motion_button_TouchButtonStartResource;
static import org_allbinary_input_motion_button_TouchButtonUpResource;
static import org_allbinary_input_motion_button_TouchButtonDownResource;
static import org_allbinary_input_motion_button_TouchButtonTurnLeftResource;
static import org_allbinary_input_motion_button_TouchButtonTurnRightResource;
static import org_allbinary_input_motion_button_TouchButtonStrafeLeftResource;
static import org_allbinary_input_motion_button_TouchButtonStrafeRightResource;

class TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory : org_allbinary_animation_resource_BaseResourceAnimationInterfaceFactoryInterfaceFactory.BaseResourceAnimationInterfaceFactoryInterfaceFactory
{
    alias Image = javax_microedition_lcdui_Image.Image;
    alias AnimationBehaviorFactory = org_allbinary_animation_AnimationBehaviorFactory.AnimationBehaviorFactory;
    alias NullAnimationFactory = org_allbinary_animation_NullAnimationFactory.NullAnimationFactory;
    alias OneRowSpriteIndexedAnimationFactory = org_allbinary_animation_image_sprite_OneRowSpriteIndexedAnimationFactory.OneRowSpriteIndexedAnimationFactory;
    alias BaseResourceAnimationInterfaceFactoryInterfaceFactory = org_allbinary_animation_resource_BaseResourceAnimationInterfaceFactoryInterfaceFactory.BaseResourceAnimationInterfaceFactoryInterfaceFactory;
    alias Features = org_allbinary_game_configuration_feature_Features.Features;
    alias ResourceLoadingLevelFactory = org_allbinary_game_resource_ResourceLoadingLevelFactory.ResourceLoadingLevelFactory;
    alias ProgressCanvas = org_allbinary_graphics_canvas_transition_progress_ProgressCanvas.ProgressCanvas;
    alias ProgressCanvasFactory = org_allbinary_graphics_canvas_transition_progress_ProgressCanvasFactory.ProgressCanvasFactory;
    alias OpenGLFeatureFactory = org_allbinary_graphics_opengles_OpenGLFeatureFactory.OpenGLFeatureFactory;
    alias ImageCache = org_allbinary_image_ImageCache.ImageCache;
    alias ImageCacheFactory = org_allbinary_image_ImageCacheFactory.ImageCacheFactory;
    alias StdUtil = org_allbinary_logic_StdUtil.StdUtil;
    alias StringMaker = org_allbinary_logic_string_StringMaker.StringMaker;
    alias OperatingSystemFactory = org_allbinary_logic_system_os_OperatingSystemFactory.OperatingSystemFactory;
    alias ImageCompleteUtil = org_allbinary_media_image_ImageCompleteUtil.ImageCompleteUtil;
    alias TouchButtonBlankResource = org_allbinary_input_motion_button_TouchButtonBlankResource.TouchButtonBlankResource;
    alias TouchButtonResource = org_allbinary_input_motion_button_TouchButtonResource.TouchButtonResource;
    alias TouchButtonGenericActionResource = org_allbinary_input_motion_button_TouchButtonGenericActionResource.TouchButtonGenericActionResource;
    alias TouchButtonStartResource = org_allbinary_input_motion_button_TouchButtonStartResource.TouchButtonStartResource;
    alias TouchButtonUpResource = org_allbinary_input_motion_button_TouchButtonUpResource.TouchButtonUpResource;
    alias TouchButtonDownResource = org_allbinary_input_motion_button_TouchButtonDownResource.TouchButtonDownResource;
    alias TouchButtonTurnLeftResource = org_allbinary_input_motion_button_TouchButtonTurnLeftResource.TouchButtonTurnLeftResource;
    alias TouchButtonTurnRightResource = org_allbinary_input_motion_button_TouchButtonTurnRightResource.TouchButtonTurnRightResource;
    alias TouchButtonStrafeLeftResource = org_allbinary_input_motion_button_TouchButtonStrafeLeftResource.TouchButtonStrafeLeftResource;
    alias TouchButtonStrafeRightResource = org_allbinary_input_motion_button_TouchButtonStrafeRightResource.TouchButtonStrafeRightResource;
    static if (__traits(hasMember, org_allbinary_animation_resource_BaseResourceAnimationInterfaceFactoryInterfaceFactory.BaseResourceAnimationInterfaceFactoryInterfaceFactory, "init_") && __traits(getOverloads, org_allbinary_animation_resource_BaseResourceAnimationInterfaceFactoryInterfaceFactory.BaseResourceAnimationInterfaceFactoryInterfaceFactory, "init_").length > 0) alias init_ = org_allbinary_animation_resource_BaseResourceAnimationInterfaceFactoryInterfaceFactory.BaseResourceAnimationInterfaceFactoryInterfaceFactory.init_;
    static if (__traits(hasMember, org_allbinary_animation_resource_BaseResourceAnimationInterfaceFactoryInterfaceFactory.BaseResourceAnimationInterfaceFactoryInterfaceFactory, "initImageCache") && __traits(getOverloads, org_allbinary_animation_resource_BaseResourceAnimationInterfaceFactoryInterfaceFactory.BaseResourceAnimationInterfaceFactoryInterfaceFactory, "initImageCache").length > 0) alias initImageCache = org_allbinary_animation_resource_BaseResourceAnimationInterfaceFactoryInterfaceFactory.BaseResourceAnimationInterfaceFactoryInterfaceFactory.initImageCache;
    static if (__traits(hasMember, org_allbinary_animation_resource_BaseResourceAnimationInterfaceFactoryInterfaceFactory.BaseResourceAnimationInterfaceFactoryInterfaceFactory, "isLoadingLevel") && __traits(getOverloads, org_allbinary_animation_resource_BaseResourceAnimationInterfaceFactoryInterfaceFactory.BaseResourceAnimationInterfaceFactoryInterfaceFactory, "isLoadingLevel").length > 0) alias isLoadingLevel = org_allbinary_animation_resource_BaseResourceAnimationInterfaceFactoryInterfaceFactory.BaseResourceAnimationInterfaceFactoryInterfaceFactory.isLoadingLevel;
    static if (__traits(hasMember, org_allbinary_animation_resource_BaseResourceAnimationInterfaceFactoryInterfaceFactory.BaseResourceAnimationInterfaceFactoryInterfaceFactory, "isFeature") && __traits(getOverloads, org_allbinary_animation_resource_BaseResourceAnimationInterfaceFactoryInterfaceFactory.BaseResourceAnimationInterfaceFactoryInterfaceFactory, "isFeature").length > 0) alias isFeature = org_allbinary_animation_resource_BaseResourceAnimationInterfaceFactoryInterfaceFactory.BaseResourceAnimationInterfaceFactoryInterfaceFactory.isFeature;
    

    static TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory createFactory()
    {
        return new TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory("TouchButton Animations");
    }
    

    this(string name)
    {
        super(name, StdUtil.getInstance().createHashtable(), StdUtil.getInstance().createHashtable(), StdUtil.getInstance().createHashtable());
    }
    

    override void init_(int level)
    {
        this.initImageCache(ImageCacheFactory.getInstance(), level);
    }
    

    override void initImageCache(ImageCache imageCache, int level)
    {
        if (this.isInitialized()) {
            return;
        }
        int portion = 140;
        string loadingString = jstr(new StringMaker().append(this.toString()).append(" Loading: "));
        int index = 0;
        ProgressCanvas progressCanvas = ProgressCanvasFactory.getInstance();
        progressCanvas.addPortion(portion, loadingString, index++);
        TouchButtonResource touchButtonBlankResource = TouchButtonBlankResource.getInstance();
        TouchButtonResource touchButtonGenericActionResource = TouchButtonGenericActionResource.getInstance();
        TouchButtonResource touchButtonStartResource = TouchButtonStartResource.getInstance();
        TouchButtonResource touchButtonUpResource = TouchButtonUpResource.getInstance();
        TouchButtonResource touchButtonDownResource = TouchButtonDownResource.getInstance();
        TouchButtonResource touchButtonTurnLeftResource = TouchButtonTurnLeftResource.getInstance();
        TouchButtonResource touchButtonTurnRightResource = TouchButtonTurnRightResource.getInstance();
        TouchButtonResource touchButtonStrafeLeftResource = TouchButtonStrafeLeftResource.getInstance();
        TouchButtonResource touchButtonStrafeRightResource = TouchButtonStrafeRightResource.getInstance();
        Image touchButtonBlankResourceImage = imageCache.getWithKey(jbox(touchButtonBlankResource.RESOURCE));
        Image touchButtonGenericActionResourceImage = imageCache.getWithKey(jbox(touchButtonGenericActionResource.RESOURCE));
        Image touchButtonStartResourceImage = imageCache.getWithKey(jbox(touchButtonStartResource.RESOURCE));
        Image touchButtonUpResourceImage = imageCache.getWithKey(jbox(touchButtonUpResource.RESOURCE));
        Image touchButtonDownResourceImage = imageCache.getWithKey(jbox(touchButtonDownResource.RESOURCE));
        Image touchButtonTurnLeftResourceImage = imageCache.getWithKey(jbox(touchButtonTurnLeftResource.RESOURCE));
        Image touchButtonTurnRightResourceImage = imageCache.getWithKey(jbox(touchButtonTurnRightResource.RESOURCE));
        Image touchButtonStrafeLeftResourceImage = imageCache.getWithKey(jbox(touchButtonStrafeLeftResource.RESOURCE));
        Image touchButtonStrafeRightResourceImage = imageCache.getWithKey(jbox(touchButtonStrafeRightResource.RESOURCE));
        NullAnimationFactory nullAnimationFactory = NullAnimationFactory.getFactoryInstance();
        if (OperatingSystemFactory.getInstance().getOperatingSystemInstance().isOverScan()) {
            imageCache.getWithKey(jbox(TouchButtonStartResource.getInstance().HINT));
        }
        progressCanvas.addPortion(portion, loadingString, index++);
        ImageCompleteUtil imageCompleteUtil = ImageCompleteUtil.getInstance();
        progressCanvas.addPortion(portion, loadingString, index++);
        imageCompleteUtil.waitForImage(touchButtonBlankResourceImage, touchButtonBlankResource.RESOURCE);
        this.add(touchButtonBlankResource.RESOURCE, OneRowSpriteIndexedAnimationFactory.createFactory(touchButtonBlankResourceImage, AnimationBehaviorFactory.getInstance()));
        this.add(touchButtonBlankResource.HINT, nullAnimationFactory);
        progressCanvas.addPortion(portion, loadingString, index++);
        imageCompleteUtil.waitForImage(touchButtonGenericActionResourceImage, touchButtonGenericActionResource.RESOURCE);
        this.add(touchButtonGenericActionResource.RESOURCE, OneRowSpriteIndexedAnimationFactory.createFactory(touchButtonGenericActionResourceImage, AnimationBehaviorFactory.getInstance()));
        this.add(touchButtonGenericActionResource.HINT, nullAnimationFactory);
        progressCanvas.addPortion(portion, loadingString, index++);
        imageCompleteUtil.waitForImage(touchButtonStartResourceImage, touchButtonStartResource.RESOURCE);
        this.add(touchButtonStartResource.RESOURCE, OneRowSpriteIndexedAnimationFactory.createFactory(touchButtonStartResourceImage, AnimationBehaviorFactory.getInstance()));
        progressCanvas.addPortion(portion, loadingString, index++);
        imageCompleteUtil.waitForImage(touchButtonUpResourceImage, touchButtonUpResource.RESOURCE);
        this.add(touchButtonUpResource.RESOURCE, OneRowSpriteIndexedAnimationFactory.createFactory(touchButtonUpResourceImage, AnimationBehaviorFactory.getInstance()));
        this.add(touchButtonUpResource.HINT, nullAnimationFactory);
        progressCanvas.addPortion(portion, loadingString, index++);
        imageCompleteUtil.waitForImage(touchButtonDownResourceImage, touchButtonDownResource.RESOURCE);
        this.add(touchButtonDownResource.RESOURCE, OneRowSpriteIndexedAnimationFactory.createFactory(touchButtonDownResourceImage, AnimationBehaviorFactory.getInstance()));
        this.add(touchButtonDownResource.HINT, nullAnimationFactory);
        progressCanvas.addPortion(portion, loadingString, index++);
        imageCompleteUtil.waitForImage(touchButtonTurnLeftResourceImage, touchButtonTurnLeftResource.RESOURCE);
        this.add(touchButtonTurnLeftResource.RESOURCE, OneRowSpriteIndexedAnimationFactory.createFactory(touchButtonTurnLeftResourceImage, AnimationBehaviorFactory.getInstance()));
        this.add(touchButtonTurnLeftResource.HINT, nullAnimationFactory);
        progressCanvas.addPortion(portion, loadingString, index++);
        imageCompleteUtil.waitForImage(touchButtonTurnRightResourceImage, touchButtonTurnRightResource.RESOURCE);
        this.add(touchButtonTurnRightResource.RESOURCE, OneRowSpriteIndexedAnimationFactory.createFactory(touchButtonTurnRightResourceImage, AnimationBehaviorFactory.getInstance()));
        this.add(touchButtonTurnRightResource.HINT, nullAnimationFactory);
        progressCanvas.addPortion(portion, loadingString, index++);
        imageCompleteUtil.waitForImage(touchButtonStrafeLeftResourceImage, touchButtonStrafeLeftResource.RESOURCE);
        this.add(touchButtonStrafeLeftResource.RESOURCE, OneRowSpriteIndexedAnimationFactory.createFactory(touchButtonStrafeLeftResourceImage, AnimationBehaviorFactory.getInstance()));
        this.add(touchButtonStrafeLeftResource.HINT, nullAnimationFactory);
        progressCanvas.addPortion(portion, loadingString, index++);
        imageCompleteUtil.waitForImage(touchButtonStrafeRightResourceImage, touchButtonStrafeRightResource.RESOURCE);
        this.add(touchButtonStrafeRightResource.RESOURCE, OneRowSpriteIndexedAnimationFactory.createFactory(touchButtonStrafeRightResourceImage, AnimationBehaviorFactory.getInstance()));
        this.add(touchButtonStrafeRightResource.HINT, nullAnimationFactory);
        if (OperatingSystemFactory.getInstance().getOperatingSystemInstance().isOverScan()) {
            Image touchButtonStartHintResource = imageCache.getWithKey(jbox(TouchButtonStartResource.getInstance().HINT));
            this.add(touchButtonStartResource.HINT, OneRowSpriteIndexedAnimationFactory.createFactory(touchButtonStartHintResource, AnimationBehaviorFactory.getInstance()));
        } else {
            this.add(touchButtonStartResource.HINT, nullAnimationFactory);
        }
        super.init_(level);
    }
    

    override bool isLoadingLevel(int level)
    {
        ResourceLoadingLevelFactory resourceLoadingLevelFactory = ResourceLoadingLevelFactory.getInstance();
        if (level == resourceLoadingLevelFactory.LOAD_TOUCH.getLevel()) {
            return true;
        } else {
            return super.isLoadingLevel(level);
        }
        return false;
    }
    

    override bool isFeature()
    {
        if (!Features.getInstance().isDefault(OpenGLFeatureFactory.getInstance().OPENGL)) {
            return true;
        } else {
            return false;
        }
        return false;
    }
}

