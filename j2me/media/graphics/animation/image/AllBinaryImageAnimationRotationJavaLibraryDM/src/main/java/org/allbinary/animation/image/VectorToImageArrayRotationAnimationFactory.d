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
module org_allbinary_animation_image_VectorToImageArrayRotationAnimationFactory;

import jall;
static import javax_microedition_lcdui_Image;
static import javax_microedition_lcdui_NullImage;
static import org_allbinary_animation_Animation;
static import org_allbinary_animation_AnimationBehaviorFactory;
static import org_allbinary_animation_VectorAnimation;
static import org_allbinary_game_configuration_GameConfigurationCentral;
static import org_allbinary_graphics_color_BasicColor;
static import org_allbinary_image_AnimationFrameToImageUtil;
static import org_allbinary_logic_math_PrimitiveIntUtil;
static import org_allbinary_math_AngleFactory;
static import org_allbinary_math_AngleInfo;
static import org_allbinary_media_ScaleProperties;
static import org_allbinary_media_image_ImageToRotationImageArrayUtil;
static import org_allbinary_vector_VectorInfo;
static import org_allbinary_animation_image_BaseImageAnimationFactory;
static import org_allbinary_animation_image_AdjustedImageArrayRotationAnimation;

class VectorToImageArrayRotationAnimationFactory : org_allbinary_animation_image_BaseImageAnimationFactory.BaseImageAnimationFactory
{
    alias Image = javax_microedition_lcdui_Image.Image;
    alias NullImage = javax_microedition_lcdui_NullImage.NullImage;
    alias Animation = org_allbinary_animation_Animation.Animation;
    alias AnimationBehaviorFactory = org_allbinary_animation_AnimationBehaviorFactory.AnimationBehaviorFactory;
    alias VectorAnimation = org_allbinary_animation_VectorAnimation.VectorAnimation;
    alias GameConfigurationCentral = org_allbinary_game_configuration_GameConfigurationCentral.GameConfigurationCentral;
    alias BasicColor = org_allbinary_graphics_color_BasicColor.BasicColor;
    alias AnimationFrameToImageUtil = org_allbinary_image_AnimationFrameToImageUtil.AnimationFrameToImageUtil;
    alias PrimitiveIntUtil = org_allbinary_logic_math_PrimitiveIntUtil.PrimitiveIntUtil;
    alias AngleFactory = org_allbinary_math_AngleFactory.AngleFactory;
    alias AngleInfo = org_allbinary_math_AngleInfo.AngleInfo;
    alias ScaleProperties = org_allbinary_media_ScaleProperties.ScaleProperties;
    alias ImageToRotationImageArrayUtil = org_allbinary_media_image_ImageToRotationImageArrayUtil.ImageToRotationImageArrayUtil;
    alias VectorInfo = org_allbinary_vector_VectorInfo.VectorInfo;
    alias BaseImageAnimationFactory = org_allbinary_animation_image_BaseImageAnimationFactory.BaseImageAnimationFactory;
    alias AdjustedImageArrayRotationAnimation = org_allbinary_animation_image_AdjustedImageArrayRotationAnimation.AdjustedImageArrayRotationAnimation;
    private Image[] imageArray;
    private int angleIncrement;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_VectorToImageArrayRotationAnimationFactory()
{
    this.imageArray = NullImage.NULL_IMAGE_ARRAY;
}
    static if (__traits(hasMember, org_allbinary_animation_image_BaseImageAnimationFactory.BaseImageAnimationFactory, "getInstance") && __traits(getOverloads, org_allbinary_animation_image_BaseImageAnimationFactory.BaseImageAnimationFactory, "getInstance").length > 0) alias getInstance = org_allbinary_animation_image_BaseImageAnimationFactory.BaseImageAnimationFactory.getInstance;
    static if (__traits(hasMember, org_allbinary_animation_image_BaseImageAnimationFactory.BaseImageAnimationFactory, "setInitialScale") && __traits(getOverloads, org_allbinary_animation_image_BaseImageAnimationFactory.BaseImageAnimationFactory, "setInitialScale").length > 0) alias setInitialScale = org_allbinary_animation_image_BaseImageAnimationFactory.BaseImageAnimationFactory.setInitialScale;
    

    this(VectorInfo vectorInfo, BasicColor basicColor, AnimationBehaviorFactory animationBehaviorFactory)
    {
        super(AnimationFrameToImageUtil.getInstance().getInstanceTranslate(vectorInfo.getWidth(), vectorInfo.getHeight(), VectorAnimation.createVectorAnimation(vectorInfo.getPoints(), basicColor, animationBehaviorFactory.getOrCreateInstance())), PrimitiveIntUtil.getArrayInstance(), 0, 0, 0, 0, animationBehaviorFactory);
        this.jfields_VectorToImageArrayRotationAnimationFactory();
        this.init_();
    }
    

    void init_()
    {
        AngleFactory angleFactory = AngleFactory.getInstance();
        this.angleIncrement = cast(int) (angleFactory.TOTAL_ANGLE) / GameConfigurationCentral.getInstance().getGameControlFidelity();
        this.imageArray = ImageToRotationImageArrayUtil.getInstance().generate(this.getImage(), this.getAngleIncrement(), cast(int) (angleFactory.TOTAL_ANGLE));
    }
    

    override Animation getInstance(int instanceId)
    {
        if (this.animationFactoryInitializationVisitor.dx != 0 || this.animationFactoryInitializationVisitor.dy != 0) {
            return new AdjustedImageArrayRotationAnimation(this.imageArray, AngleInfo.getInstance(cast(short) (this.getAngleIncrement())), cast(int) (AngleFactory.getInstance().TOTAL_ANGLE), this.animationFactoryInitializationVisitor.dx, this.animationFactoryInitializationVisitor.dy, this.animationBehaviorFactory.getOrCreateInstance());
        } else {
            return AdjustedImageArrayRotationAnimation.createAnimation(this.imageArray, AngleInfo.getInstance(cast(short) (this.angleIncrement)), cast(int) (AngleFactory.getInstance().TOTAL_ANGLE), this.animationBehaviorFactory.getOrCreateInstance());
        }
        return null;
    }
    

    int getAngleIncrement()
    {
        return this.angleIncrement;
    }
    

    override void setInitialScale(ScaleProperties scaleProperties)
    {
    }
}

