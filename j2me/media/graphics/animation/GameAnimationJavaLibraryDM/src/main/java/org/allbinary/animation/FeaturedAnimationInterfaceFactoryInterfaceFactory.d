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
module org_allbinary_animation_FeaturedAnimationInterfaceFactoryInterfaceFactory;

import jall;
static import org_allbinary_animation_resource_FeatureResourceAnimationInterfaceFactoryInterface;
static import org_allbinary_game_configuration_GameConfigurationCentral;
static import org_allbinary_game_resource_FeaturedResourceFactory;
static import org_allbinary_graphics_PointFactory;
static import org_allbinary_graphics_Rectangle;
static import org_allbinary_graphics_RectangleFactory;
static import org_allbinary_logic_string_StringMaker;
static import org_allbinary_logic_string_StringUtil;
static import org_allbinary_string_CommonSeps;
static import org_allbinary_util_BasicArrayList;
static import org_allbinary_util_BasicArrayListD;
static import org_allbinary_animation_ProceduralAnimationInterfaceFactoryInterface;
static import org_allbinary_animation_AnimationInterfaceFactoryInterface;
static import org_allbinary_animation_BasicAnimationInterfaceFactoryInterface;
static import org_allbinary_animation_NullAnimationFactory;

class FeaturedAnimationInterfaceFactoryInterfaceFactory : org_allbinary_game_resource_FeaturedResourceFactory.FeaturedResourceFactory
{
    alias FeatureResourceAnimationInterfaceFactoryInterface = org_allbinary_animation_resource_FeatureResourceAnimationInterfaceFactoryInterface.FeatureResourceAnimationInterfaceFactoryInterface;
    alias GameConfigurationCentral = org_allbinary_game_configuration_GameConfigurationCentral.GameConfigurationCentral;
    alias FeaturedResourceFactory = org_allbinary_game_resource_FeaturedResourceFactory.FeaturedResourceFactory;
    alias PointFactory = org_allbinary_graphics_PointFactory.PointFactory;
    alias Rectangle = org_allbinary_graphics_Rectangle.Rectangle;
    alias RectangleFactory = org_allbinary_graphics_RectangleFactory.RectangleFactory;
    alias StringMaker = org_allbinary_logic_string_StringMaker.StringMaker;
    alias StringUtil = org_allbinary_logic_string_StringUtil.StringUtil;
    alias CommonSeps = org_allbinary_string_CommonSeps.CommonSeps;
    alias BasicArrayList = org_allbinary_util_BasicArrayList.BasicArrayList;
    alias BasicArrayListD = org_allbinary_util_BasicArrayListD.BasicArrayListD;
    alias ProceduralAnimationInterfaceFactoryInterface = org_allbinary_animation_ProceduralAnimationInterfaceFactoryInterface.ProceduralAnimationInterfaceFactoryInterface;
    alias AnimationInterfaceFactoryInterface = org_allbinary_animation_AnimationInterfaceFactoryInterface.AnimationInterfaceFactoryInterface;
    alias BasicAnimationInterfaceFactoryInterface = org_allbinary_animation_BasicAnimationInterfaceFactoryInterface.BasicAnimationInterfaceFactoryInterface;
    alias NullAnimationFactory = org_allbinary_animation_NullAnimationFactory.NullAnimationFactory;
    private static __gshared FeaturedAnimationInterfaceFactoryInterfaceFactory jcell_INSTANCE;
    private static ref FeaturedAnimationInterfaceFactoryInterfaceFactory INSTANCE() { jclinit(); return jcell_INSTANCE; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_INSTANCE = new FeaturedAnimationInterfaceFactoryInterfaceFactory();
}
    

    this()
    {
    }
    

    static FeaturedAnimationInterfaceFactoryInterfaceFactory getInstance()
    {
        return FeaturedAnimationInterfaceFactoryInterfaceFactory.INSTANCE;
    }
    

    Rectangle getRectangle(string resource)
    {
        return this.getRectangleXY(resource, 0, 0);
    }
    

    Rectangle getRectangleXY(string resource, int x, int y)
    {
        PointFactory pointFactory = PointFactory.getInstance();
        BasicArrayList list = this.getList();
        int scale = GameConfigurationCentral.getInstance().SCALE.getValue().intValue();
        int size = this.getList().size();
        for (int index = 0; index < size; index++) {
            FeatureResourceAnimationInterfaceFactoryInterface featureInterface = jcast!(FeatureResourceAnimationInterfaceFactoryInterface)(list.objectArray[index]);
            if (featureInterface.isFeature()) {
                Rectangle rectangle = featureInterface.getRectangle(resource);
                if (rectangle !is RectangleFactory.SINGLETON) {
                    return new Rectangle(pointFactory.createXY(x, y), ((rectangle.getWidth() * scale) >> 1), ((rectangle.getHeight() * scale) >> 1));
                }
            }
        }
        throw jthrowable(new JException(jstr(new StringMaker().append("No rectangle available for current feature selection or Resource: ").append(resource))));
    }
    

    ProceduralAnimationInterfaceFactoryInterface getProcedural(string resource)
    {
        return jcast!(ProceduralAnimationInterfaceFactoryInterface)(this.getBasicAnimationInterfaceFactoryInstance(resource));
    }
    

    AnimationInterfaceFactoryInterface get(string resource)
    {
        return jcast!(AnimationInterfaceFactoryInterface)(this.getBasicAnimationInterfaceFactoryInstance(resource));
    }
    

    private BasicAnimationInterfaceFactoryInterface getBasicAnimationInterfaceFactoryInstance(string resource)
    {
        BasicArrayList list = this.getList();
        BasicArrayList resourceTypeAvailableList = new BasicArrayListD();
        int size = this.getList().size();
        FeatureResourceAnimationInterfaceFactoryInterface featureInterface;
        BasicAnimationInterfaceFactoryInterface animationInterfaceFactoryInterface;
        for (int index = 0; index < size; index++) {
            featureInterface = jcast!(FeatureResourceAnimationInterfaceFactoryInterface)(list.objectArray[index]);
            if (featureInterface.isFeature()) {
                resourceTypeAvailableList.add(featureInterface);
                animationInterfaceFactoryInterface = featureInterface.getBasicAnimationInterfaceFactoryInstance(resource);
                if (animationInterfaceFactoryInterface !is NullAnimationFactory.NULL_NOT_FOR_USE_ANIMATION_FACTORY) {
                    return animationInterfaceFactoryInterface;
                }
            }
        }
        if (resourceTypeAvailableList.size() > 0) {
            string NO_ANIMATION_AVAILABLE_FROM = "No animation available from: ";
            string FOR_FACTORIES = " factories: ";
            string FOR_RESOURCE = " for Resource: ";
            string HAS_KEY = " has: ";
            string RESOURCES_LABEL = " resources ";
            StringMaker stringBuffer = new StringMaker();
            stringBuffer.append(NO_ANIMATION_AVAILABLE_FROM);
            stringBuffer.appendint(resourceTypeAvailableList.size());
            stringBuffer.append(CommonSeps.getInstance().FORWARD_SLASH);
            stringBuffer.appendint(size);
            stringBuffer.append(FOR_FACTORIES);
            int size2 = resourceTypeAvailableList.size();
            for (int index = 0; index < size2; index++) {
                stringBuffer.append(jstr(resourceTypeAvailableList.get(index)));
                stringBuffer.append(CommonSeps.getInstance().COMMA_SEP);
            }
            stringBuffer.append(FOR_RESOURCE);
            stringBuffer.append(resource);
            for (int index = 0; index < size; index++) {
                stringBuffer.append(CommonSeps.getInstance().NEW_LINE);
                featureInterface = jcast!(FeatureResourceAnimationInterfaceFactoryInterface)(list.objectArray[index]);
                if (featureInterface.isFeature()) {
                    stringBuffer.append(StringUtil.getInstance().toString(featureInterface));
                    stringBuffer.append(HAS_KEY);
                    stringBuffer.appendint(featureInterface.getHashtable().size());
                    stringBuffer.append(RESOURCES_LABEL);
                }
            }
            throw jthrowable(new JException(jstr(stringBuffer)));
        } else {
            StringMaker stringBuffer = new StringMaker();
            for (int index = 0; index < size; index++) {
                featureInterface = jcast!(FeatureResourceAnimationInterfaceFactoryInterface)(list.objectArray[index]);
                stringBuffer.append(jstr(featureInterface));
                stringBuffer.append(CommonSeps.getInstance().SPACE);
            }
            string result = jstr(stringBuffer);
            stringBuffer.delete_(0, stringBuffer.length());
            throw jthrowable(new JException(jstr(stringBuffer.append("No feature resource type available for Resource: ").append(resource).append(" Resource Factories Available: ").append(result))));
        }
        return null;
    }
}

