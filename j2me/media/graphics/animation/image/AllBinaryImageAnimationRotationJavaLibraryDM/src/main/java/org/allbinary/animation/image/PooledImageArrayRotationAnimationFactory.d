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
module org_allbinary_animation_image_PooledImageArrayRotationAnimationFactory;

import jall;
static import javax_microedition_lcdui_Image;
static import org_allbinary_animation_Animation;
static import org_allbinary_animation_AnimationBehaviorFactory;
static import org_allbinary_animation_AnimationInterfaceFactoryInterface;
static import org_allbinary_game_configuration_GameConfigurationCentral;
static import org_allbinary_logic_NullUtil;
static import org_allbinary_math_AngleFactory;
static import org_allbinary_media_ScaleProperties;
static import org_allbinary_media_image_ImageToRotationImageArrayUtil;
static import org_allbinary_animation_image_ImageArrayRotationAnimationInfo;
static import org_allbinary_animation_image_AdjustedImageArrayRotationAnimation;

//TWB - Adjustments should be done in the resource creation and not at the animation level
class PooledImageArrayRotationAnimationFactory : JObjectBase, org_allbinary_animation_AnimationInterfaceFactoryInterface.AnimationInterfaceFactoryInterface
{
    alias Image = javax_microedition_lcdui_Image.Image;
    alias Animation = org_allbinary_animation_Animation.Animation;
    alias AnimationBehaviorFactory = org_allbinary_animation_AnimationBehaviorFactory.AnimationBehaviorFactory;
    alias AnimationInterfaceFactoryInterface = org_allbinary_animation_AnimationInterfaceFactoryInterface.AnimationInterfaceFactoryInterface;
    alias GameConfigurationCentral = org_allbinary_game_configuration_GameConfigurationCentral.GameConfigurationCentral;
    alias NullUtil = org_allbinary_logic_NullUtil.NullUtil;
    alias AngleFactory = org_allbinary_math_AngleFactory.AngleFactory;
    alias ScaleProperties = org_allbinary_media_ScaleProperties.ScaleProperties;
    alias ImageToRotationImageArrayUtil = org_allbinary_media_image_ImageToRotationImageArrayUtil.ImageToRotationImageArrayUtil;
    alias ImageArrayRotationAnimationInfo = org_allbinary_animation_image_ImageArrayRotationAnimationInfo.ImageArrayRotationAnimationInfo;
    alias AdjustedImageArrayRotationAnimation = org_allbinary_animation_image_AdjustedImageArrayRotationAnimation.AdjustedImageArrayRotationAnimation;
    private JObject allBinaryImageRotationAnimationInfo;
    private AnimationBehaviorFactory animationBehaviorFactory;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_PooledImageArrayRotationAnimationFactory()
{
    this.allBinaryImageRotationAnimationInfo = NullUtil.getInstance().NULL_OBJECT;
}
    

    static PooledImageArrayRotationAnimationFactory createFactory(Image image, AnimationBehaviorFactory animationBehaviorFactory)
    {
        int totalAngle = cast(int) (AngleFactory.getInstance().TOTAL_ANGLE);
        int angleIncrement = (totalAngle / GameConfigurationCentral.getInstance().getGameControlFidelity());
        return new PooledImageArrayRotationAnimationFactory(image, image.getWidth(), image.getHeight(), -(image.getWidth() >> 2), -(image.getHeight() >> 2), angleIncrement, animationBehaviorFactory);
    }
    

    static PooledImageArrayRotationAnimationFactory createDXY(Image image, int dx, int dy, AnimationBehaviorFactory animationBehaviorFactory)
    {
        int totalAngle = cast(int) (AngleFactory.getInstance().TOTAL_ANGLE);
        int angleIncrement = (totalAngle / GameConfigurationCentral.getInstance().getGameControlFidelity());
        return new PooledImageArrayRotationAnimationFactory(image, image.getWidth(), image.getHeight(), dx, dy, angleIncrement, animationBehaviorFactory);
    }
    

    this(Image image, int width, int height, int dx, int dy, int angleIncrement, AnimationBehaviorFactory animationBehaviorFactory)
    {
        this.jfields_PooledImageArrayRotationAnimationFactory();
        this.animationBehaviorFactory = animationBehaviorFactory;
        int totalAngle = cast(int) (AngleFactory.getInstance().TOTAL_ANGLE);
        Image[] imageArray = ImageToRotationImageArrayUtil.getInstance().generate(image, angleIncrement, totalAngle);
        this.allBinaryImageRotationAnimationInfo = new ImageArrayRotationAnimationInfo(imageArray, angleIncrement, totalAngle, dx, dy);
    }
    

    Animation getInstance(int instanceId)
    {
        return AdjustedImageArrayRotationAnimation.createAdjustedImageArrayRotationAnimationInfo(this.allBinaryImageRotationAnimationInfo, this.animationBehaviorFactory.getOrCreateInstance());
    }
    

    void setInitialScale(ScaleProperties scaleProperties)
    {
    }
}

