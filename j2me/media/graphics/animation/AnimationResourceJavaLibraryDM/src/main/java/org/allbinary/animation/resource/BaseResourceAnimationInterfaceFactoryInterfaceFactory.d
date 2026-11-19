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
module org_allbinary_animation_resource_BaseResourceAnimationInterfaceFactoryInterfaceFactory;

import jall;
static import org_allbinary_animation_BasicAnimationInterfaceFactoryInterface;
static import org_allbinary_animation_NullAnimationFactory;
static import org_allbinary_game_resource_ResourceLoadingLevelFactory;
static import org_allbinary_graphics_Rectangle;
static import org_allbinary_graphics_RectangleFactory;
static import org_allbinary_image_ImageCache;
static import org_allbinary_logic_communication_log_LogUtil;
static import org_allbinary_logic_string_StringMaker;
static import org_allbinary_string_CommonSeps;
static import org_allbinary_string_CommonStrings;
static import org_allbinary_util_ABHashtable;
static import org_allbinary_animation_resource_FeatureResourceAnimationInterfaceFactoryInterface;

class BaseResourceAnimationInterfaceFactoryInterfaceFactory : JObjectBase, org_allbinary_animation_resource_FeatureResourceAnimationInterfaceFactoryInterface.FeatureResourceAnimationInterfaceFactoryInterface
{
    alias BasicAnimationInterfaceFactoryInterface = org_allbinary_animation_BasicAnimationInterfaceFactoryInterface.BasicAnimationInterfaceFactoryInterface;
    alias NullAnimationFactory = org_allbinary_animation_NullAnimationFactory.NullAnimationFactory;
    alias ResourceLoadingLevelFactory = org_allbinary_game_resource_ResourceLoadingLevelFactory.ResourceLoadingLevelFactory;
    alias Rectangle = org_allbinary_graphics_Rectangle.Rectangle;
    alias RectangleFactory = org_allbinary_graphics_RectangleFactory.RectangleFactory;
    alias ImageCache = org_allbinary_image_ImageCache.ImageCache;
    alias LogUtil = org_allbinary_logic_communication_log_LogUtil.LogUtil;
    alias StringMaker = org_allbinary_logic_string_StringMaker.StringMaker;
    alias CommonSeps = org_allbinary_string_CommonSeps.CommonSeps;
    alias CommonStrings = org_allbinary_string_CommonStrings.CommonStrings;
    alias ABHashtable = org_allbinary_util_ABHashtable.ABHashtable;
    alias FeatureResourceAnimationInterfaceFactoryInterface = org_allbinary_animation_resource_FeatureResourceAnimationInterfaceFactoryInterface.FeatureResourceAnimationInterfaceFactoryInterface;
    LogUtil logUtil;
    CommonStrings commonStrings;
    private ABHashtable hashtable;
    private ABHashtable rectangleHashtable;
    private ABHashtable rectangleArrayOfArraysHashtable;
    private string name;
    private bool initialized;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_BaseResourceAnimationInterfaceFactoryInterfaceFactory()
{
    this.logUtil = LogUtil.getInstance();
    this.commonStrings = CommonStrings.getInstance();
}
    

    this(string name, ABHashtable hashtable, ABHashtable rectangleHashtable, ABHashtable rectangleArrayHashtable)
    {
        this.jfields_BaseResourceAnimationInterfaceFactoryInterfaceFactory();
        this.hashtable = hashtable;
        this.rectangleHashtable = rectangleHashtable;
        this.rectangleArrayOfArraysHashtable = rectangleArrayHashtable;
        this.name = name;
    }
    

    string getName()
    {
        return this.name;
    }
    

    void init_(int level)
    {
        CommonStrings commonStrings = CommonStrings.getInstance();
        this.logUtil.putF(jstr(new StringMaker().append("Available List of Animations: ").append(jstr(this.hashtable))), this, commonStrings.INIT);
        this.setInitialized(true);
    }
    

    void initImageCache(ImageCache imageCache, int level)
    {
    }
    

    void add(string resource, BasicAnimationInterfaceFactoryInterface animationInterfaceFactoryInterface)
    {
        if (this.hashtable.containsKey(resource)) {
            throw jthrowable(new JException(jstr(new StringMaker().append("Resource Already Created: ").append(resource))));
        }
        this.hashtable.put(resource, animationInterfaceFactoryInterface);
    }
    

    BasicAnimationInterfaceFactoryInterface getBasicAnimationInterfaceFactoryInstance(string resource)
    {
        JObject basicAnimationInterfaceFactoryInterfaceCanBeNull = this.hashtable.get(resource);
        if (basicAnimationInterfaceFactoryInterfaceCanBeNull is null) {
            return NullAnimationFactory.NULL_NOT_FOR_USE_ANIMATION_FACTORY;
        }
        return jcast!(BasicAnimationInterfaceFactoryInterface)(basicAnimationInterfaceFactoryInterfaceCanBeNull);
    }
    

    Rectangle getRectangle(string resource)
    {
        JObject rectangleCanBeNull = this.rectangleHashtable.get(resource);
        if (rectangleCanBeNull is null) {
            return RectangleFactory.SINGLETON;
        }
        return jcast!(Rectangle)(rectangleCanBeNull);
    }
    

    void addRectangle(string resource, Rectangle rectangle)
    {
        this.rectangleHashtable.put(resource, rectangle);
    }
    

    Rectangle[][] getRectangleArrayOfArrays(string resource)
    {
        JObject valueCanBeNull = this.rectangleArrayOfArraysHashtable.get(resource);
        if (valueCanBeNull !is null) {
            Rectangle[][] rectangleArrayOfArrays = jarrayOf!(Rectangle[][])(valueCanBeNull);
            return rectangleArrayOfArrays;
        } else {
            return RectangleFactory.ARRAY_OF_ARRAYS;
        }
        return null;
    }
    

    void addRectangleArrayOfArrays(string resource, Rectangle[][] rectangleArrayOfArrays)
    {
        this.rectangleArrayOfArraysHashtable.put(resource, rectangleArrayOfArrays);
    }
    

    bool isFeature()
    {
        return false;
    }
    

    bool isLoadingLevel(int level)
    {
        ResourceLoadingLevelFactory resourceLoadingLevelFactory = ResourceLoadingLevelFactory.getInstance();
        if (level == resourceLoadingLevelFactory.LOAD_ALL.getLevel()) {
            return true;
        } else {
            return false;
        }
        return false;
    }
    

    override string toString()
    {
        return jstr(new StringMaker().append(jclassName(this)).append(CommonSeps.getInstance().SEMICOLON).append(CommonSeps.getInstance().SPACE).append(this.name));
    }
    

    ABHashtable getHashtable()
    {
        return this.hashtable;
    }
    

    ABHashtable getRectangleHashtable()
    {
        return this.rectangleHashtable;
    }
    

    ABHashtable getRectangleArrayOfArraysHashtable()
    {
        return this.rectangleArrayOfArraysHashtable;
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

