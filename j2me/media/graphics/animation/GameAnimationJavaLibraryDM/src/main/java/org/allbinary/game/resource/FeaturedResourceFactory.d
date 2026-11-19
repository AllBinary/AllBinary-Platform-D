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
module org_allbinary_game_resource_FeaturedResourceFactory;

import jall;
static import org_allbinary_game_configuration_feature_Features;
static import org_allbinary_game_configuration_feature_GameFeatureControlledInterface;
static import org_allbinary_game_configuration_feature_GraphicsFeatureFactory;
static import org_allbinary_logic_communication_log_LogUtil;
static import org_allbinary_logic_string_StringMaker;
static import org_allbinary_logic_string_StringUtil;
static import org_allbinary_string_CommonLabels;
static import org_allbinary_string_CommonSeps;
static import org_allbinary_string_CommonStrings;
static import org_allbinary_util_BasicArrayList;
static import org_allbinary_util_BasicArrayListD;
static import org_allbinary_game_resource_ResourceLoadingLevelFactory;

class FeaturedResourceFactory : JObjectBase
{
    alias Features = org_allbinary_game_configuration_feature_Features.Features;
    alias GameFeatureControlledInterface = org_allbinary_game_configuration_feature_GameFeatureControlledInterface.GameFeatureControlledInterface;
    alias GraphicsFeatureFactory = org_allbinary_game_configuration_feature_GraphicsFeatureFactory.GraphicsFeatureFactory;
    alias LogUtil = org_allbinary_logic_communication_log_LogUtil.LogUtil;
    alias StringMaker = org_allbinary_logic_string_StringMaker.StringMaker;
    alias StringUtil = org_allbinary_logic_string_StringUtil.StringUtil;
    alias CommonLabels = org_allbinary_string_CommonLabels.CommonLabels;
    alias CommonSeps = org_allbinary_string_CommonSeps.CommonSeps;
    alias CommonStrings = org_allbinary_string_CommonStrings.CommonStrings;
    alias BasicArrayList = org_allbinary_util_BasicArrayList.BasicArrayList;
    alias BasicArrayListD = org_allbinary_util_BasicArrayListD.BasicArrayListD;
    alias ResourceLoadingLevelFactory = org_allbinary_game_resource_ResourceLoadingLevelFactory.ResourceLoadingLevelFactory;
    LogUtil logUtil;
    private BasicArrayList list;
    private CommonStrings commonStrings;
    private string ANIMATION_FEATURES = "Animation Features: Vector: ";
    private string IMAGE_LABEL = " Image: ";
    private string IMAGE_GRAPHICS_ARRAY = "Image Array: ";
    private string IMAGE_GRAPHICS_ROTATION = "Image Rotate: ";
    private string SPRITE_QUARTER = " Sprite Quarter: ";
    private string SPRITE_FULL = " Sprite Full: ";
    private string IS_LOADING_LEVEL_LABEL = " isLoadingLevel ";
    private string IS_FEATURE = " isFeature: ";
    private string GAME_FEATURE_CONTROLLED = "GameFeatureControlledInterface: ";

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_FeaturedResourceFactory()
{
    this.logUtil = LogUtil.getInstance();
    this.list = new BasicArrayListD();
    this.commonStrings = CommonStrings.getInstance();
}
    

    this()
    {
        this.jfields_FeaturedResourceFactory();
    }
    

    void init_(int level)
    {
        int size = this.list.size();
        for (int index = 0; index < size; index++) {
            GameFeatureControlledInterface featureInterface = jcast!(GameFeatureControlledInterface)(this.list.objectArray[index]);
            bool isLoadingLevel = featureInterface.isLoadingLevel(level);
            bool isFeature = featureInterface.isFeature();
            this.logUtil.putF(jstr(new StringMaker().append(this.GAME_FEATURE_CONTROLLED).append(jstr(featureInterface)).append(this.IS_LOADING_LEVEL_LABEL).append(ResourceLoadingLevelFactory.getInstance().getLevelString(level)).append(CommonSeps.getInstance().COLON_SEP).appendboolean(isLoadingLevel).append(this.IS_FEATURE).appendboolean(isFeature)), this, this.commonStrings.INIT);
            if (isLoadingLevel && isFeature) {
                featureInterface.init_(level);
            }
        }
        Features features = Features.getInstance();
        GraphicsFeatureFactory graphicsFeatureFactory = GraphicsFeatureFactory.getInstance();
        StringMaker stringBuffer = new StringMaker();
        stringBuffer.append(this.ANIMATION_FEATURES);
        stringBuffer.appendboolean(features.isFeature(graphicsFeatureFactory.VECTOR_GRAPHICS));
        stringBuffer.append(this.IMAGE_LABEL);
        stringBuffer.appendboolean(features.isFeature(graphicsFeatureFactory.IMAGE_GRAPHICS));
        this.logUtil.putF(jstr(stringBuffer), this, this.commonStrings.INIT);
        if (features.isFeature(graphicsFeatureFactory.IMAGE_GRAPHICS)) {
            stringBuffer.delete_(0, stringBuffer.length());
            stringBuffer.append(this.IMAGE_GRAPHICS_ARRAY);
            stringBuffer.appendboolean(features.isFeature(graphicsFeatureFactory.IMAGE_TO_ARRAY_GRAPHICS));
            stringBuffer.append(this.IMAGE_GRAPHICS_ROTATION);
            stringBuffer.appendboolean(features.isFeature(graphicsFeatureFactory.IMAGE_TO_ARRAY_GRAPHICS));
            stringBuffer.append(this.SPRITE_QUARTER);
            stringBuffer.appendboolean(features.isFeature(graphicsFeatureFactory.SPRITE_QUARTER_ROTATION_GRAPHICS));
            stringBuffer.append(this.SPRITE_FULL);
            stringBuffer.appendboolean(features.isFeature(graphicsFeatureFactory.SPRITE_FULL_GRAPHICS));
            this.logUtil.putF(jstr(stringBuffer), this, this.commonStrings.INIT);
        }
    }
    

    void clear()
    {
        this.list.clear();
    }
    

    void add(GameFeatureControlledInterface featureInterface)
    {
        this.logUtil.putF(jstr(new StringMaker().append(CommonLabels.getInstance().START_LABEL).append(StringUtil.getInstance().toString(featureInterface))), this, this.commonStrings.ADD);
        this.list.add(featureInterface);
    }
    

    BasicArrayList getList()
    {
        return this.list;
    }
}

