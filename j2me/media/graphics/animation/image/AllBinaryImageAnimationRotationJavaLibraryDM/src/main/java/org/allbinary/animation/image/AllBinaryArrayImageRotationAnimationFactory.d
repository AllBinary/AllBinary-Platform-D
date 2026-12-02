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
module org_allbinary_animation_image_AllBinaryArrayImageRotationAnimationFactory;

import jall;
static import javax_microedition_lcdui_Image;
static import javax_microedition_lcdui_NullImage;
static import org_allbinary_animation_Animation;
static import org_allbinary_animation_AnimationBehaviorFactory;
static import org_allbinary_game_configuration_GameConfigurationCentral;
static import org_allbinary_logic_math_PrimitiveIntUtil;
static import org_allbinary_math_AngleFactory;
static import org_allbinary_math_AngleInfo;
static import org_allbinary_media_image_ImageToRotationImageArrayUtil;
static import org_allbinary_animation_image_BaseImageAnimationFactory;
static import org_allbinary_animation_image_ImageArrayRotationAnimation;
static import org_allbinary_animation_image_AdjustedImageArrayRotationAnimation;

class AllBinaryArrayImageRotationAnimationFactory : org_allbinary_animation_image_BaseImageAnimationFactory.BaseImageAnimationFactory
{
    alias Image = javax_microedition_lcdui_Image.Image;
    alias NullImage = javax_microedition_lcdui_NullImage.NullImage;
    alias Animation = org_allbinary_animation_Animation.Animation;
    alias AnimationBehaviorFactory = org_allbinary_animation_AnimationBehaviorFactory.AnimationBehaviorFactory;
    alias GameConfigurationCentral = org_allbinary_game_configuration_GameConfigurationCentral.GameConfigurationCentral;
    alias PrimitiveIntUtil = org_allbinary_logic_math_PrimitiveIntUtil.PrimitiveIntUtil;
    alias AngleFactory = org_allbinary_math_AngleFactory.AngleFactory;
    alias AngleInfo = org_allbinary_math_AngleInfo.AngleInfo;
    alias ImageToRotationImageArrayUtil = org_allbinary_media_image_ImageToRotationImageArrayUtil.ImageToRotationImageArrayUtil;
    alias BaseImageAnimationFactory = org_allbinary_animation_image_BaseImageAnimationFactory.BaseImageAnimationFactory;
    alias ImageArrayRotationAnimation = org_allbinary_animation_image_ImageArrayRotationAnimation.ImageArrayRotationAnimation;
    alias AdjustedImageArrayRotationAnimation = org_allbinary_animation_image_AdjustedImageArrayRotationAnimation.AdjustedImageArrayRotationAnimation;
    private Image[] imageArray;
    private int angleIncrement;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_AllBinaryArrayImageRotationAnimationFactory()
{
    this.imageArray = NullImage.NULL_IMAGE_ARRAY;
}
    static if (__traits(hasMember, org_allbinary_animation_image_BaseImageAnimationFactory.BaseImageAnimationFactory, "getInstance") && __traits(getOverloads, org_allbinary_animation_image_BaseImageAnimationFactory.BaseImageAnimationFactory, "getInstance").length > 0) alias getInstance = org_allbinary_animation_image_BaseImageAnimationFactory.BaseImageAnimationFactory.getInstance;
    

    static AllBinaryArrayImageRotationAnimationFactory createFactory(Image image, int dx, int dy)
    {
        AllBinaryArrayImageRotationAnimationFactory arrayImageRotationAnimationFactory = new AllBinaryArrayImageRotationAnimationFactory(image, image.getWidth(), image.getHeight(), cast(int) (AngleFactory.getInstance().TOTAL_ANGLE) / GameConfigurationCentral.getInstance().getGameControlFidelity(), AnimationBehaviorFactory.getInstance());
        arrayImageRotationAnimationFactory.initDXY(dx, dy);
        return arrayImageRotationAnimationFactory;
    }
    

    static AllBinaryArrayImageRotationAnimationFactory createFactoryA(Image image, int dx, int dy, int angleIncrement)
    {
        AllBinaryArrayImageRotationAnimationFactory arrayImageRotationAnimationFactory = new AllBinaryArrayImageRotationAnimationFactory(image, image.getWidth(), image.getHeight(), angleIncrement, AnimationBehaviorFactory.getInstance());
        arrayImageRotationAnimationFactory.initDXY(dx, dy);
        return arrayImageRotationAnimationFactory;
    }
    

    this(Image image, int width, int height, int angleIncrement, AnimationBehaviorFactory animationBehaviorFactory)
    {
        super(image, PrimitiveIntUtil.getArrayInstance(), width, height, 0, 0, animationBehaviorFactory);
        this.jfields_AllBinaryArrayImageRotationAnimationFactory();
        this.angleIncrement = angleIncrement;
        this.init_();
    }
    

    private void init_()
    {
        this.setImageArray(ImageToRotationImageArrayUtil.getInstance().generate(this.getImage(), this.getAngleIncrement(), cast(int) (AngleFactory.getInstance().TOTAL_ANGLE)));
    }
    

    private void initDXY(int dx, int dy)
    {
        this.animationFactoryInitializationVisitor.dx = dx;
        this.animationFactoryInitializationVisitor.dy = dy;
        this.animationFactoryInitializationVisitor.originalDx = dx;
        this.animationFactoryInitializationVisitor.originalDy = dy;
    }
    

    override Animation getInstance(int instanceId)
    {
        Image[] scaledImageArray = new Image[](cast(int) this.imageArray.length);
        int size = cast(int) scaledImageArray.length;
        Image image = this.getImage();
        for (int index = 0; index < size; index++) {
            scaledImageArray[index] = this.animationFactoryImageScaleUtil.createImage(image, image.getWidth(), image.getHeight(), this.scaleProperties.scaleWidth, this.scaleProperties.scaleHeight);
        }
        if (this.animationFactoryInitializationVisitor.dx != 0 || this.animationFactoryInitializationVisitor.dy != 0) {
            this.animationFactoryImageScaleUtil.processAdjust(this);
            return new AdjustedImageArrayRotationAnimation(scaledImageArray, AngleInfo.getInstance(cast(short) (this.getAngleIncrement())), cast(int) (AngleFactory.getInstance().TOTAL_ANGLE), this.animationFactoryInitializationVisitor.dx, this.animationFactoryInitializationVisitor.dy, this.animationBehaviorFactory.getOrCreateInstance());
        } else {
            return new ImageArrayRotationAnimation(scaledImageArray, AngleInfo.getInstance(cast(short) (this.getAngleIncrement())), cast(int) (AngleFactory.getInstance().TOTAL_ANGLE), this.animationBehaviorFactory.getOrCreateInstance());
        }
        return null;
    }
    

    void setImageArray(Image[] imageArray)
    {
        this.imageArray = imageArray;
    }
    

    int getAngleIncrement()
    {
        return this.angleIncrement;
    }
}

