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
module org_allbinary_game_configuration_feature_GraphicsFeatureFactory;

import jall;
static import org_allbinary_logic_string_StringUtil;
static import org_allbinary_game_configuration_feature_GraphicsFeature;

class GraphicsFeatureFactory : JObjectBase
{
    alias StringUtil = org_allbinary_logic_string_StringUtil.StringUtil;
    alias GraphicsFeature = org_allbinary_game_configuration_feature_GraphicsFeature.GraphicsFeature;
    GraphicsFeature NONE;
    GraphicsFeature TRANSPARENT_IMAGE_CREATION;
    GraphicsFeature IMAGE_GRAPHICS;
    GraphicsFeature IMAGE_ROTATION_ON_THE_FLY;
    GraphicsFeature IMAGE_TO_ARRAY_GRAPHICS;
    GraphicsFeature SPRITE_QUARTER_ROTATION_GRAPHICS;
    GraphicsFeature SPRITE_FULL_GRAPHICS;
    GraphicsFeature VECTOR_GRAPHICS;
    GraphicsFeature VECTOR_TO_IMAGE_GRAPHICS;
    private static __gshared GraphicsFeatureFactory jcell_instance;
    private static ref GraphicsFeatureFactory instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new GraphicsFeatureFactory();
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_GraphicsFeatureFactory()
{
    this.NONE = new GraphicsFeature(StringUtil.getInstance().NULL_STRING);
    this.TRANSPARENT_IMAGE_CREATION = new GraphicsFeature("Transparent Image Creation");
    this.IMAGE_GRAPHICS = new GraphicsFeature("Image Graphics");
    this.IMAGE_ROTATION_ON_THE_FLY = new GraphicsFeature("Image Rotated On The Fly");
    this.IMAGE_TO_ARRAY_GRAPHICS = new GraphicsFeature("Image To Array Graphics");
    this.SPRITE_QUARTER_ROTATION_GRAPHICS = new GraphicsFeature("Sprite Quarter Rotation Graphics");
    this.SPRITE_FULL_GRAPHICS = new GraphicsFeature("Sprite Full Rotation Graphics");
    this.VECTOR_GRAPHICS = new GraphicsFeature("BasicArrayList Graphics");
    this.VECTOR_TO_IMAGE_GRAPHICS = new GraphicsFeature("BasicArrayList To Image Graphics");
}
    

    static GraphicsFeatureFactory getInstance()
    {
        return GraphicsFeatureFactory.instance;
    }
    

    this()
    {
        this.jfields_GraphicsFeatureFactory();
    }
}

