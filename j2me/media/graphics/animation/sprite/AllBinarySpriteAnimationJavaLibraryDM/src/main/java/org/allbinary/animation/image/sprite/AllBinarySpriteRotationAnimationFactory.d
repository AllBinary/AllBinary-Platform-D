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
module org_allbinary_animation_image_sprite_AllBinarySpriteRotationAnimationFactory;

import jall;
static import javax_microedition_lcdui_Image;
static import javax_microedition_lcdui_game_Sprite;
static import org_allbinary_animation_Animation;
static import org_allbinary_animation_AnimationBehaviorFactory;
static import org_allbinary_animation_ProceduralAnimationInterfaceFactoryInterface;
static import org_allbinary_animation_image_BaseImageAnimationFactory;
static import org_allbinary_image_sprite_AnimationFactorySpriteScaleUtil;
static import org_allbinary_logic_communication_log_ForcedLogUtil;
static import org_allbinary_logic_math_PrimitiveIntUtil;
static import org_allbinary_animation_image_sprite_AllBinarySpriteRotationAnimation;
static import org_allbinary_animation_image_sprite_AllBinaryAdjustedSpriteRotationAnimation;

class AllBinarySpriteRotationAnimationFactory : org_allbinary_animation_image_BaseImageAnimationFactory.BaseImageAnimationFactory, org_allbinary_animation_ProceduralAnimationInterfaceFactoryInterface.ProceduralAnimationInterfaceFactoryInterface
{
    alias Image = javax_microedition_lcdui_Image.Image;
    alias Sprite = javax_microedition_lcdui_game_Sprite.Sprite;
    alias Animation = org_allbinary_animation_Animation.Animation;
    alias AnimationBehaviorFactory = org_allbinary_animation_AnimationBehaviorFactory.AnimationBehaviorFactory;
    alias ProceduralAnimationInterfaceFactoryInterface = org_allbinary_animation_ProceduralAnimationInterfaceFactoryInterface.ProceduralAnimationInterfaceFactoryInterface;
    alias BaseImageAnimationFactory = org_allbinary_animation_image_BaseImageAnimationFactory.BaseImageAnimationFactory;
    alias AnimationFactorySpriteScaleUtil = org_allbinary_image_sprite_AnimationFactorySpriteScaleUtil.AnimationFactorySpriteScaleUtil;
    alias ForcedLogUtil = org_allbinary_logic_communication_log_ForcedLogUtil.ForcedLogUtil;
    alias PrimitiveIntUtil = org_allbinary_logic_math_PrimitiveIntUtil.PrimitiveIntUtil;
    alias AllBinarySpriteRotationAnimation = org_allbinary_animation_image_sprite_AllBinarySpriteRotationAnimation.AllBinarySpriteRotationAnimation;
    alias AllBinaryAdjustedSpriteRotationAnimation = org_allbinary_animation_image_sprite_AllBinaryAdjustedSpriteRotationAnimation.AllBinaryAdjustedSpriteRotationAnimation;
    private AnimationFactorySpriteScaleUtil animationFactorySpriteScaleUtil;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_AllBinarySpriteRotationAnimationFactory()
{
    this.animationFactorySpriteScaleUtil = AnimationFactorySpriteScaleUtil.getInstance();
}
    static if (__traits(hasMember, org_allbinary_animation_image_BaseImageAnimationFactory.BaseImageAnimationFactory, "getInstance") && __traits(getOverloads, org_allbinary_animation_image_BaseImageAnimationFactory.BaseImageAnimationFactory, "getInstance").length > 0) alias getInstance = org_allbinary_animation_image_BaseImageAnimationFactory.BaseImageAnimationFactory.getInstance;
    

    static AllBinarySpriteRotationAnimationFactory createWHDY(Image image, int dx, int dy, AnimationBehaviorFactory animationBehaviorFactory)
    {
        AllBinarySpriteRotationAnimationFactory spriteRotationAnimationFactory = new AllBinarySpriteRotationAnimationFactory(image, PrimitiveIntUtil.getArrayInstance(), (image.getHeight() >> 2), (image.getHeight() >> 2), 0, 0, animationBehaviorFactory);
        spriteRotationAnimationFactory.initWH(dx, dy);
        return spriteRotationAnimationFactory;
    }
    

    static AllBinarySpriteRotationAnimationFactory createWH(Image image, AnimationBehaviorFactory animationBehaviorFactory)
    {
        return AllBinarySpriteRotationAnimationFactory.createWHDY(image, 0, 0, animationBehaviorFactory);
    }
    

    static AllBinarySpriteRotationAnimationFactory createDXY(Image image, int dx, int dy, AnimationBehaviorFactory animationBehaviorFactory)
    {
        AllBinarySpriteRotationAnimationFactory spriteRotationAnimationFactory = new AllBinarySpriteRotationAnimationFactory(image, PrimitiveIntUtil.getArrayInstance(), image.getHeight(), image.getHeight(), 0, 0, animationBehaviorFactory);
        spriteRotationAnimationFactory.init_(dx, dy);
        return spriteRotationAnimationFactory;
    }
    

    static AllBinarySpriteRotationAnimationFactory createDXYQ(Image image, int dx, int dy, AnimationBehaviorFactory animationBehaviorFactory)
    {
        AllBinarySpriteRotationAnimationFactory spriteRotationAnimationFactory = new AllBinarySpriteRotationAnimationFactory(image, PrimitiveIntUtil.getArrayInstance(), (image.getHeight() >> 2), (image.getHeight() >> 2), 0, 0, animationBehaviorFactory);
        spriteRotationAnimationFactory.init_(dx, dy);
        return spriteRotationAnimationFactory;
    }
    

    static AllBinarySpriteRotationAnimationFactory createQ(Image image, AnimationBehaviorFactory animationBehaviorFactory)
    {
        return new AllBinarySpriteRotationAnimationFactory(image, PrimitiveIntUtil.getArrayInstance(), (image.getHeight() >> 2), (image.getHeight() >> 2), 0, 0, animationBehaviorFactory);
    }
    

    static AllBinarySpriteRotationAnimationFactory createWHF(Image image, AnimationBehaviorFactory animationBehaviorFactory)
    {
        return new AllBinarySpriteRotationAnimationFactory(image, PrimitiveIntUtil.getArrayInstance(), image.getHeight(), image.getHeight(), 0, 0, animationBehaviorFactory);
    }
    

    this(Image image, int[] sequenceArray, int width, int height, int dx, int dy, AnimationBehaviorFactory animationBehaviorFactory)
    {
        super(image, sequenceArray, width, height, dx, dy, animationBehaviorFactory);
        this.jfields_AllBinarySpriteRotationAnimationFactory();
        if (animationBehaviorFactory is AnimationBehaviorFactory.getInstance()) {
            ForcedLogUtil.log("Using default AnimationBehaviorFactory with IndexedAnimationFactory", this);
        }
    }
    

    void init_(int dx, int dy)
    {
        this.animationFactoryInitializationVisitor.dx = dx;
        this.animationFactoryInitializationVisitor.dy = dy;
    }
    

    private void initWH(int dx, int dy)
    {
        this.init_(dx, dy);
        this.animationFactoryInitializationVisitor.dx += -this.animationFactoryInitializationVisitor.width / 5;
        this.animationFactoryInitializationVisitor.dy += -this.animationFactoryInitializationVisitor.height / 5;
    }
    

    override Animation getInstance(int instanceId)
    {
        Sprite sprite = this.animationFactorySpriteScaleUtil.createImage(this.getImage(), this.animationFactoryInitializationVisitor.width, this.animationFactoryInitializationVisitor.height, this.scaleProperties.scaleWidth, this.scaleProperties.scaleHeight);
        if (this.animationFactoryInitializationVisitor.dx != 0 || this.animationFactoryInitializationVisitor.dy != 0) {
            return new AllBinaryAdjustedSpriteRotationAnimation(sprite, this.getImage(), this.animationFactoryInitializationVisitor.dx, this.animationFactoryInitializationVisitor.dy, this.animationBehaviorFactory.getOrCreateInstance());
        } else {
            return new AllBinarySpriteRotationAnimation(sprite, this.getImage(), this.animationBehaviorFactory.getOrCreateInstance());
        }
        return null;
    }
    

    Animation getInstanceAnimation(Animation animationInterface)
    {
        return this.getInstance(0);
    }
}

